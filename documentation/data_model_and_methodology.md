# Data model and methodology

## Model

| Table | Role |
|---|---|
| FactRecruitment | Fact: one row per campaign × provider (funnel counts, costs, 90/180-day outcomes) |
| DimDate | Calendar, joined on campaign close date |
| DimRole | Department, role family, seniority, title, typical salary |
| DimChannel | Source group, channel, provider |
| DimLocation | Region, country, city, salary factor |
| Recruitment Measures | Holds all measures (380 in the model; 156 used by the report) |
| Timeline Metric, Cohort View | Field parameters that switch the measure shown on the timelines |

All four relationships run many-to-one from the fact table, single direction. The model also contains three scenario tables (`Scenario Budget Change`, `Scenario Retention Change`, `Scenario Horizon`) that the published pages do not use.

## Metric definitions

| Metric | Definition |
|---|---|
| Recruitment spend | Advertising + agency fees + referral bonuses + internal recruitment cost (EUR) |
| Cost per hire | Spend ÷ reported hires |
| Cost per 180-day retained hire | Spend on 180-day-mature cohorts ÷ hires retained at 180 days |
| 90-day probation pass rate | Passed probation ÷ 90-day eligible hires |
| 90-day early leaver rate | Early leavers ÷ 90-day eligible hires |
| 180-day retention rate | Retained ÷ 180-day eligible hires |
| Cohort readiness | Eligible hires ÷ all hires, with the number still awaiting maturity |
| Funnel rates | Qualified ÷ applicants; interviewed ÷ qualified; offers ÷ interviewed; accepted ÷ offers; hires ÷ accepted |
| Matched cost index | A provider's spend ÷ the spend that peers in the same source group would need for the same role × city hire mix (1.00× = parity) |
| Hires per €1,000 | Hires ÷ spend × 1,000 |

Quality measures use only cohorts mature enough to be judged. Recent campaigns appear in volume and cost measures, but not yet in retention rates.
