# Seattle New Business Licenses: Business Leads with Phone and NAICS

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/seattle-new-business-licenses)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20business-brightgreen)](#pricing)

**Export new Seattle business licenses with legal name, trade name, ownership type, NAICS code and industry, phone, address, ZIP, license start date and state UBI number.** Filter by industry, NAICS, ownership type, ZIP or keyword. No API key.

Seattle licensed 319 new businesses in the 30 days to 9 December, and every one lists a phone number. 220 were LLCs and 232 have a Seattle address. Landlords, short-term rentals, therapists, consultants and remodelers led the list.

**Try it now →** [apify.com/Turboextract/seattle-new-business-licenses](https://apify.com/Turboextract/seattle-new-business-licenses)

---

## Why this exists

- Seattle publishes every active business license in one table, with new ones mixed in among 85,000 existing licenses.
- Start dates are stored as plain text, and some are months in the future.
- Businesses based outside Seattle need a city license too, so they appear alongside local shops.
- Accountants, insurers and vendors want new Seattle businesses with phone and NAICS code in one sheet.

---

## Who this is for

- **Accountants, bookkeepers and payroll firms** chasing brand new businesses
- **Business insurance and banking** reps
- **Web, marketing and POS vendors** selling to new local companies
- **B2B SaaS teams** targeting a NAICS segment in Seattle
- **Researchers** tracking new business formation in the city

---

## What you get

```json
{
  "businessName": "DREAM TRANSIT LLC",
  "tradeName": "DREAM TRANSIT",
  "ownershipType": "LLC - Multi Member",
  "naicsCode": "488999",
  "industry": "All Other Support Activities for Transportation",
  "licenseStartDate": "2026-12-08",
  "phone": "(206) 822-5188",
  "street": "6025 LANHAM SW",
  "city": "SEATTLE",
  "state": "WA",
  "zipCode": "98126",
  "cityAccountNumber": "0008972210815199",
  "ubi": "604456019"
}
```

---

## How it works

```mermaid
flowchart LR
    A[Date range and filters] --> B[Seattle business license data] --> C[Newest licenses first] --> D[Clean rows with phone and NAICS]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Started within days**, like 30.
3. Add **Industries**, like `restaurant`, or **NAICS codes**, like `236`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~seattle-new-business-licenses/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"startedWithinDays": 30, "ownershipTypes": ["LLC"], "maxResults": 500}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/seattle-new-business-licenses").call(run_input={"naicsCodes": ["722"], "seattleAddressOnly": True})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["businessName"], row["industry"], row["phone"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `startedWithinDays` | 30 | Licenses that started in the last N days |
| `industries` | – | Words in the NAICS industry name |
| `naicsCodes` | – | NAICS codes or prefixes |
| `ownershipTypes` | – | LLC, corporation, sole proprietorship and so on |
| `zipCodes` | – | ZIP codes or prefixes |
| `keywords` | – | Words in the legal or trade name |
| `seattleAddressOnly` | false | Only businesses with a Seattle address |
| `includeUpcoming` | false | Add licenses that start after today |
| `withPhoneOnly` | false | Only businesses with a phone number |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per business delivered.** 1,000 businesses cost $2.

| Option | 1,000 businesses |
|---|---|
| **Seattle New Business Licenses** | **$2** |
| Paid new business lead lists | $100s per month |
| Copying records from the city site by hand | hours every week |

---

## Common use cases

- **Bookkeeping and tax outreach** to new LLCs
- **Insurance and banking** leads by industry
- **Contractor supply** leads from new remodelers and electricians (NAICS 236, 238)
- **Territory planning** by ZIP and industry
- **Datasets**: Seattle business formation for research or AI

---

## Tips for best results

- Schedule a weekly run with **Started within days** at 7.
- Use NAICS prefixes for clean segments: 722 restaurants, 236 builders, 238 trade contractors, 541 professional services.
- Turn on **Seattle address only** to skip out-of-town firms that only work in the city.

---

## Pairs well with

- [Washington New Contractors](https://apify.com/Turboextract/washington-new-contractors): new L&I contractor licenses across the state
- [US City New Businesses](https://apify.com/Turboextract/us-city-new-businesses): new businesses in Chicago, Los Angeles and San Francisco
- [NYC New Business Licenses](https://apify.com/Turboextract/nyc-new-business-licenses): new DCWP licenses in New York City

---

## FAQ

**Do I need a key?** No. The actor reads the City of Seattle active business license dataset.

**What counts as new?** A license whose start date falls in your window. Some businesses register ahead of opening, so their start date is later than today; turn on Include upcoming start dates to get them.

**Why are some addresses outside Seattle?** Any business that works in Seattle needs a city license, wherever it is based.

**How fresh is the data?** The city updates the dataset regularly, usually within days of a license being issued.

---

## SEO keywords

Seattle new business licenses, new businesses Seattle WA, Seattle business license lookup export, Seattle business leads with phone, new LLCs Seattle, Washington new business list, Seattle NAICS business data

---

## Support

- Actor page: https://apify.com/Turboextract/seattle-new-business-licenses
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
