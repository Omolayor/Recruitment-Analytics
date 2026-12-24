# Recruitment Analytics: Which Channels Turn Recruitment Spend into Lasting Hires?

### 🏅 Top 5 Finalist: ZoomCharts 4U Reports Challenge (November 2026)

![Power BI](https://img.shields.io/badge/Power%20BI-Desktop-F2C811?logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-156%20measures%20documented-B0306B)
![ZoomCharts](https://img.shields.io/badge/ZoomCharts-Drill%20Down%20PRO-E2007A)
![Award](https://img.shields.io/badge/Award-Top%205%20Finalist-2E4A9E)

**[▶ View the interactive Power BI dashboard](https://app.powerbi.com/view?r=eyJrIjoiYTZlZjJlYjctZWRhYS00M2MxLWFmZTYtMzQ1NzgzOTE4NDZlIiwidCI6IjQ2NTRiNmYxLTBlNDctNDU3OS1hOGExLTAyZmU5ZDk0M2M3YiIsImMiOjl9)** · **[💼 LinkedIn](https://www.linkedin.com/in/akindele-omolayo-ab638222b)**

A four-page Power BI report that judges recruitment sources by the cost of a hire who is **still there after 180 days**, not just by cost per hire. It follows €9.58m of spend through the hiring funnel to 90-day probation and 180-day retention, across 4 source groups, 8 providers, 36 roles and 4 cities.

| Page | Question it answers |
|---|---|
| **Overview** | Which channels turn recruitment investment into lasting hires? |
| **Funnel** | Where does the recruitment funnel lose momentum? |
| **Quality** | Which hiring outcomes last beyond probation and day 180? |
| **Providers** | Which providers deliver lasting value for recruitment spend? |

![Overview page](screenshots/01_overview.png)

---

## Contents

[Award](#award-and-recognition) · [Business problem](#business-problem) · [Dataset](#dataset) · [Data model](#data-model-and-preparation) · [Methodology](#analytical-methodology) · [Pages](#dashboard-pages) · [Key findings](#key-findings) · [Tools](#tools-and-technologies) · [Structure](#repository-structure) · [Author](#author)

---

## Award and recognition

<img src="screenshots/award_certificate_4U_Nov2026.png" alt="Certificate: Top 5 Finalist, ZoomCharts 4U Reports Challenge, November 2026" width="460" align="right">

* **Result:** **Top 5 Finalist** in the ZoomCharts 4U Reports Challenge, November 2026 (*Power BI Recruitment Dashboard Challenge*).
* **Certificate wording:** *"In recognition of being a Top 5 Finalist in the ZoomCharts 4U Reports Challenge for a Power BI recruitment dashboard."*
* **Organiser:** [ZoomCharts](https://zoomcharts.com).

<br clear="right">

## Business problem

Talent teams often rank sourcing channels by **cost per hire**. That number hides two things:

* **Quality:** a cheap hire who leaves during probation is expensive.
* **Concentration:** one channel can absorb most of the budget while delivering a small share of hires.

The report answers one question: *which sources buy hires that stay, and at what real price?*

## Dataset

The data is the challenge's synthetic recruitment dataset. It is **not redistributed here**; see [`data/README.md`](data/README.md).

| Item | Value |
|---|---|
| Campaign-provider rows | 2,361 (609 campaigns, closed 31 Jan 2024 – 30 Sep 2026) |
| Sources | 4 source groups, 6 channels, 8 providers |
| Roles | 36 (6 departments, 12 role families, 3 seniority levels) |
| Locations | 4 cities, 4 countries, 3 regions |
| Integrity (author's check) | No duplicate keys, zero orphan foreign keys; total cost reconciles with its four components on every row |
| Maturity | 90- and 180-day outcomes are blank for cohorts not yet mature; they are kept as blanks, not zeros |

## Data model and preparation

* **Star schema:** one fact table (`FactRecruitment`) and four dimensions (date, role, channel, location), with four many-to-one, single-direction relationships.
* **Field parameters:**
  * `Timeline Metric` lets one timeline switch between hires, spend, applicants and other measures;
  * `Cohort View` switches between eligible and retained hires.
* **Power Query:** types every column explicitly and keeps immature outcomes blank. See [`power-query/queries.pq`](power-query/queries.pq).

Details: [`documentation/data_model_and_methodology.md`](documentation/data_model_and_methodology.md) · [`documentation/data_dictionary.md`](documentation/data_dictionary.md).

## Analytical methodology

The model holds 380 measures. The **156** that the report uses (directly, through field parameters, or as dependencies) are in [`dax/measures.dax`](dax/measures.dax), grouped by display folder:

* **The core metric, cost per 180-day retained hire:** spend on cohorts old enough to be judged at 180 days, divided by the hires still retained at 180 days.
* **Mature cohorts only:** 90-day probation pass, early-leaver, 180-day retention and success rates use only eligible hires, and each page shows how many hires are still awaiting maturity.
* **Full funnel:** applicants → qualified → interviewed → offers → accepted → hires, with stage conversion rates and cost per applicant, per qualified applicant and per interviewed candidate.
* **Like-for-like provider benchmark:** each provider's spend is compared with what peers in the same source group would have spent on the same role × city mix (*matched cost index*, where 1.00× is parity). This stops providers who fill expensive senior roles from looking worse than they are.
* **Salary context:** location-adjusted salary references give an implied agency fee rate.
* **Month-over-month KPI cards and a provider watchlist** with SVG sparklines, built as HTML measures.
* **Navigation:**
  * ZoomCharts drill-downs (source group → provider; department → role family → role);
  * bookmark tabs (Map, Cities, Channels, Watchlist) and channel-group toggles;
  * a reset button and info tooltips.

## Dashboard pages

| | |
|---|---|
| **1. Overview**<br>Hires, spend, qualification rate, applicant-to-hire rate and 180-day retention; hires by month; cost per hire vs retention by source; time to fill by department; channel contribution with group toggles. | ![](screenshots/01_overview.png) |
| **2. Funnel**<br>Applicant-to-hire yield; the six-stage pipeline; applicants by month; cost per qualified applicant by source group; offer acceptance by department; hire conversion and qualified applicants by source group. | ![](screenshots/02_funnel.png) |
| **3. Quality**<br>90-day probation pass, 180-day retention, performance score and cohort readiness; quality by source group; retention and performance evidence by department; 90-day leaver rate by source group. | ![](screenshots/03_quality.png) |
| **4. Providers**<br>Spend, cost per hire, retained-hire cost, active providers and hires per €1,000; peer benchmark; hire vs spend share; cost per retained hire by source group; a provider performance scorecard. | ![](screenshots/04_providers.png) |

## Key findings

These figures come from the challenge dataset (all campaigns, January 2024 – September 2026) and were checked against the raw data. They describe that synthetic data, not real labour markets.

| Finding | Value |
|---|---|
| Recruitment spend / hires | €9.58m / 4,048 hires (€2,367 per hire) |
| 180-day retention | 79.5% (2,654 of 3,340 eligible hires) |
| Cost per 180-day retained hire | €3,022 overall |
| External recruiters | 59% of spend, 12% of hires; €13,666 per retained hire (other groups: €1,180 – €1,528) |
| Agency fees | 56.1% of all spend |
| 90-day leaver rate | Paid advertising 22.0% vs employee networks 3.5% |
| Hire conversion | Employee networks 10.8% of applicants hired vs paid advertising 1.6% |

## Tools and technologies

* **Power BI Desktop:** Power Query (M), DAX, star-schema modelling, field parameters, bookmarks.
* **ZoomCharts Drill Down PRO visuals:** Combo Bar PRO, Timeline PRO, Scatter PRO.
* **HTML Content visual:** KPI cards, month-over-month indicators and the provider watchlist, written as DAX-generated HTML and SVG.
* **Native visuals:** table, slicers and page navigator.

## Repository structure

```
├── README.md
├── dashboard/README.md                     How to open the report and connect the data
├── data/README.md                          Dataset description (data not redistributed)
├── dax/
│   ├── measures.dax                        The 156 measures the report uses
│   └── calculated_tables_and_columns.dax   Field parameters and calculated columns
├── power-query/queries.pq                  All Power Query (M) queries
├── documentation/
│   ├── data_dictionary.md                  Tables, columns, types, relationships
│   └── data_model_and_methodology.md       Model design and metric definitions
└── screenshots/                            All four report pages and the award certificate
```

## Author

**Akindele (Victor) Omolayo** · Applied Statistics, Data Science and Power BI · [LinkedIn](https://www.linkedin.com/in/akindele-omolayo-ab638222b) · [GitHub](https://github.com/Omolayor)
