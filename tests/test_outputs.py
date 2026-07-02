import json

EXPECTED = {
    "total_requests": 6,
    "unique_ips": 3,
    "top_path": "/index.html",
}


def test_report_matches_expected():
    """Success criterion: report.json contains the required fields with the correct values."""
    with open("/app/report.json") as f:
        report = json.load(f)

    assert report == EXPECTED