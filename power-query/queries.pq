// Recruitment Channel Value — Power Query (M)
// Source paths were removed; point the source at your copy of Recruitment_Channel_Value_Challenge.xlsx.

// ---------- DimChannel ----------
DimChannel =
let
    Source = Excel.Workbook(File.Contents("<path to the challenge workbook>"), null, true),
    DimChannel_Sheet = Source{[Item="DimChannel",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimChannel_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers", {{"ChannelKey", Int64.Type}, {"ChannelGroup", type text}, {"Channel", type text}, {"Provider", type text}, {"ColorHex", type text}}, "en-US")
in
    #"Changed Type"

// ---------- DimDate ----------
DimDate =
let
    Source = Excel.Workbook(File.Contents("<path to the challenge workbook>"), null, true),
    DimDate_Sheet = Source{[Item="DimDate",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimDate_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers", {{"Date", type date}, {"Year", Int64.Type}, {"Quarter", type text}, {"MonthNo", Int64.Type}, {"Month", type text}, {"YearMonth", type text}, {"YearMonthSort", Int64.Type}}, "en-US")
in
    #"Changed Type"

// ---------- DimLocation ----------
DimLocation =
let
    Source = Excel.Workbook(File.Contents("<path to the challenge workbook>"), null, true),
    DimLocation_Sheet = Source{[Item="DimLocation",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimLocation_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers", {{"LocationKey", Int64.Type}, {"Region", type text}, {"Country", type text}, {"City", type text}, {"SalaryFactor", type number}}, "en-US")
in
    #"Changed Type"

// ---------- DimRole ----------
DimRole =
let
    Source = Excel.Workbook(File.Contents("<path to the challenge workbook>"), null, true),
    DimRole_Sheet = Source{[Item="DimRole",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimRole_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers", {{"RoleKey", Int64.Type}, {"Department", type text}, {"RoleFamily", type text}, {"Seniority", type text}, {"SeniorityOrder", Int64.Type}, {"RoleTitle", type text}, {"TypicalSalaryEUR", Currency.Type}}, "en-US")
in
    #"Changed Type"

// ---------- FactRecruitment ----------
FactRecruitment =
let
    Source = Excel.Workbook(File.Contents("<path to the challenge workbook>"), null, true),
    FactRecruitment_Sheet = Source{[Item="FactRecruitment",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(FactRecruitment_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers", {{"CampaignChannelKey", Int64.Type}, {"CampaignID", type text}, {"CloseDate", type date}, {"RoleKey", Int64.Type}, {"ChannelKey", Int64.Type}, {"LocationKey", Int64.Type}, {"Applicants", Int64.Type}, {"QualifiedApplicants", Int64.Type}, {"InterviewedCandidates", Int64.Type}, {"Offers", Int64.Type}, {"AcceptedOffers", Int64.Type}, {"Hires", Int64.Type}, {"AdvertisingCostEUR", Currency.Type}, {"AgencyFeesEUR", Currency.Type}, {"ReferralBonusesEUR", Currency.Type}, {"InternalRecruitmentCostEUR", Currency.Type}, {"RecruiterHours", type number}, {"TotalTimeToFillDays", Int64.Type}, {"Mature90", Int64.Type}, {"Eligible90Hires", Int64.Type}, {"PassedProbation90", Int64.Type}, {"EarlyLeavers90", Int64.Type}, {"Mature180", Int64.Type}, {"Eligible180Hires", Int64.Type}, {"Retained180", Int64.Type}, {"Successful180", Int64.Type}, {"PerformanceRatedHires", Int64.Type}, {"PerformanceScoreTotal", Int64.Type}, {"TotalCostEUR", Currency.Type}}, "en-US")
in
    #"Changed Type"

// ---------- Model & Dictionary ----------
Model & Dictionary =
let
    Source = Excel.Workbook(File.Contents("<path to the challenge workbook>"), null, true),
    #"Model & Dictionary_Sheet" = Source{[Item="Model & Dictionary",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(#"Model & Dictionary_Sheet", [PromoteAllScalars=true])
in
    #"Promoted Headers"
