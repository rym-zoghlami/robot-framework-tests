# Robot Framework Tests: UI (Selenium) + API (Requests)

[![Robot tests](https://github.com/rym-zoghlami/robot-framework-tests/actions/workflows/tests.yml/badge.svg)](https://github.com/rym-zoghlami/robot-framework-tests/actions/workflows/tests.yml)
![Robot Framework](https://img.shields.io/badge/Robot%20Framework-7-000000?logo=robotframework&logoColor=white)
![Selenium](https://img.shields.io/badge/SeleniumLibrary-6-43B02A?logo=selenium&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.11-3776AB?logo=python&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-blue)

Keyword-driven tests for **Shady Meadows B&B** ([automationintesting.online](https://automationintesting.online)), a public hotel demo site. The suite covers the **UI** with SeleniumLibrary, the **API** with RequestsLibrary, and **checks across both layers**.

## What is tested

| Suite | Tests | Why it matters |
|---|---|---|
| `ui/contact_form.robot` | a guest sends a message and is thanked by name · empty form refused · **boundary values** (phone, subject, message length) | The first contact a guest has with the hotel |
| `ui/admin_login.robot` | valid login opens the admin area · wrong password, unknown user, wrong case are refused | Access control |
| `ui/reservation_price.robot` | **cross-layer**: for each room type, the price on screen = the API price, and *nights × price + cleaning + service = total* | A wrong total costs money and trust |
| `api/api.robot` | rooms have valid data · login returns a token cookie / 403 without one · a valid message → 201 · an invalid one → 400 with **every** field error | Contract and validation rules |

**Last run: 11 tests (17 scenarios with the data-driven ones), 11 passing.**

## Good practices shown
- **Page objects in Robot.** One `.resource` file per page (`HomePage`, `AdminPage`, `ReservationPage`); the tests contain no locators.
- **Business-readable tests.** `Price Summary Should Add Up`, `Login Should Fail With`… a PO can read them.
- **Data-driven with `[Template]`.** Boundary values and refused logins are tables, not copy-paste.
- **Custom Python library.** `TestData.py` gives unique `[AUTO]` names, future stay dates and amount parsing.
- **Cross-layer oracle.** The UI is checked against the API, not against hard-coded numbers.
- **Robust clicks.** `Click Safely` scrolls instantly to the centre first; the site's smooth scrolling and sticky navbar otherwise cause intercepted clicks.
- **Evidence.** A screenshot on every failure; CI uploads the HTML report and log.

## Run it

```bash
python -m venv .venv
.venv/Scripts/activate        # Windows  (Linux/macOS: source .venv/bin/activate)
pip install -r requirements.txt

robot --outputdir results tests                  # everything
robot --outputdir results --include smoke tests  # smoke only
robot --outputdir results --include api tests    # API only
robot --variable BROWSER:chrome tests            # watch it in a visible browser
```
Then open `results/report.html`.

## Project structure
```
tests/
  ui/        contact_form · admin_login · reservation_price
  api/       api
resources/
  common.resource     browser setup, variables, Click Safely
  api.resource        API keywords (RequestsLibrary)
  pages/              HomePage · AdminPage · ReservationPage
libraries/
  TestData.py         custom Python keywords
```

## Observations on the demo site (as I would report them)

| # | Observation | Severity |
|---|---|---|
| 1 | A 400 on `POST /api/message` returns the **internal Java class and method names** (`com.automationintesting.api.MessageController.createMessage…`) in `errorMessage` | Low (information disclosure) |
| 2 | Contact messages, including the guest's **email and phone**, can be read through the API **without logging in** | High (access control) |

Both are covered in my [BDD + security tests](https://github.com/rym-zoghlami/bdd-security-tests) project.

---
Part of my [QA portfolio](https://rym-zoghlami.github.io/qa-portfolio/) · Rim Zoghlami, QA Engineer
