"""Test-data helpers: every record a test creates is unique and tagged [AUTO]."""
from datetime import date, timedelta
import re
import time

from robot.api.deco import keyword, library


@library(scope="GLOBAL", auto_keywords=False)
class TestData:

    @keyword
    def unique_guest_name(self, prefix="QA Robot"):
        """Return e.g. '[AUTO] QA Robot 1765190000' so each run's data is easy to find and clean."""
        return f"[AUTO] {prefix} {int(time.time())}"

    @keyword
    def stay_dates(self, days_ahead=60, nights=2):
        """Check-in far enough ahead to be free, as ISO strings for the reservation URL."""
        checkin = date.today() + timedelta(days=int(days_ahead))
        checkout = checkin + timedelta(days=int(nights))
        return checkin.isoformat(), checkout.isoformat()

    @keyword
    def money_to_int(self, text):
        """'£240' or '£100 x 2 nights' -> 240 / 100 (first number in the text)."""
        match = re.search(r"\d+", text.replace(",", ""))
        if not match:
            raise AssertionError(f"No amount found in '{text}'")
        return int(match.group())
