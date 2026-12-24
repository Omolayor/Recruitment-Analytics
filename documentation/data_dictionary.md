# Data dictionary

Columns as loaded into the model.

## DimChannel

| Column | Type |
|---|---|
| ChannelKey | int64 |
| ChannelGroup | string |
| Channel | string |
| Provider | string |
| ColorHex | string |

## DimDate

| Column | Type |
|---|---|
| Date | dateTime |
| Year | int64 |
| Quarter | string |
| MonthNo | int64 |
| Month | string |
| YearMonth | string |
| YearMonthSort | int64 |
| Timeline Month | int64 (calculated) |

## DimLocation

| Column | Type |
|---|---|
| LocationKey | int64 |
| Region | string |
| Country | string |
| City | string |
| SalaryFactor | double |
| Map Latitude | double (calculated) |
| Map Longitude | double (calculated) |

## DimRole

| Column | Type |
|---|---|
| RoleKey | int64 |
| Department | string |
| RoleFamily | string |
| Seniority | string |
| SeniorityOrder | int64 |
| RoleTitle | string |
| TypicalSalaryEUR | decimal |

## FactRecruitment

| Column | Type |
|---|---|
| CampaignChannelKey | int64 |
| CampaignID | string |
| CloseDate | dateTime |
| RoleKey | int64 |
| ChannelKey | int64 |
| LocationKey | int64 |
| Applicants | int64 |
| QualifiedApplicants | int64 |
| InterviewedCandidates | int64 |
| Offers | int64 |
| AcceptedOffers | int64 |
| Hires | int64 |
| AdvertisingCostEUR | decimal |
| AgencyFeesEUR | decimal |
| ReferralBonusesEUR | decimal |
| InternalRecruitmentCostEUR | decimal |
| RecruiterHours | double |
| TotalTimeToFillDays | int64 |
| Mature90 | int64 |
| Eligible90Hires | int64 |
| PassedProbation90 | int64 |
| EarlyLeavers90 | int64 |
| Mature180 | int64 |
| Eligible180Hires | int64 |
| Retained180 | int64 |
| Successful180 | int64 |
| PerformanceRatedHires | int64 |
| PerformanceScoreTotal | int64 |
| TotalCostEUR | decimal |
| UI Map City Source Caption | string (calculated) |

## Model & Dictionary

| Column | Type |
|---|---|
| Type | string |
| Table / field | string |
| Related field / data type | string |
| Definition / instruction | string |

## Relationships

| From | To | Active |
|---|---|---|
| FactRecruitment[ChannelKey] | DimChannel[ChannelKey] | yes |
| FactRecruitment[RoleKey] | DimRole[RoleKey] | yes |
| FactRecruitment[LocationKey] | DimLocation[LocationKey] | yes |
| FactRecruitment[CloseDate] | DimDate[Date] | yes |
