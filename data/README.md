# Data

The report uses the ZoomCharts 4U Reports Challenge (November 2026) dataset, `Recruitment_Channel_Value_Challenge.xlsx`. It is a synthetic recruitment dataset provided by the challenge organisers.

**The dataset is not included in this repository.** Download it from the challenge page and point the `DataFile` Power Query parameter at your copy.

| Sheet | Rows | Grain |
|---|---|---|
| FactRecruitment | 2,361 | One campaign × channel provider |
| DimRole | 36 | Role (department, role family, seniority, title) |
| DimChannel | 8 | Sourcing provider within a channel |
| DimLocation | 4 | City |
| DimDate | 1,096 | Day |
| Model & Dictionary | 29 | Field descriptions from the organisers |
