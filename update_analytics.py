"""Collect reported Homebrew install events for this tap."""
import json
from pathlib import Path
from urllib.request import urlopen

ROOT = Path(__file__).resolve().parent
TAP = "humbertodias/tap"
PERIODS = ("30d", "90d", "365d")


def fetch_counts(period):
    url = f"https://formulae.brew.sh/api/analytics/install/{period}.json"
    with urlopen(url, timeout=60) as response:
        items = json.load(response)["items"]
    if not items:
        raise ValueError(f"Empty Homebrew report for {period}")
    return {
        item["formula"].removeprefix(f"{TAP}/"): int(str(item["count"]).replace(",", ""))
        for item in items if item["formula"].startswith(f"{TAP}/")
    }


def main():
    formulas = sorted(path.stem for path in (ROOT / "Formula").glob("*.rb"))
    counts = {period: fetch_counts(period) for period in PERIODS}
    data = {
        name: {period: report.get(name, "—") for period, report in counts.items()}
        for name in formulas
    }
    (ROOT / "analytics.json").write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n")


if __name__ == "__main__":
    main()
