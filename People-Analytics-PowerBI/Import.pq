// Query: dim_date
let
 FolderPath = "C:\PeopleAnalytics\data\",
 Source = Csv.Document(File.Contents(FolderPath & "dim_date.csv"),[Delimiter=",",Encoding=65001,QuoteStyle=QuoteStyle.Csv]),
 Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
 Typed = Table.TransformColumnTypes(Headers, {{"date", type date}, {"year", Int64.Type}, {"month", Int64.Type}, {"month_end", type date}}, "en-GB")
in Typed

// Query: dim_employee
let
 FolderPath = "C:\PeopleAnalytics\data\",
 Source = Csv.Document(File.Contents(FolderPath & "dim_employee.csv"),[Delimiter=",",Encoding=65001,QuoteStyle=QuoteStyle.Csv]),
 Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
 Typed = Table.TransformColumnTypes(Headers, {{"employee_id", Int64.Type}, {"hire_date", type date}, {"leave_date", type date}, {"leave_type", type text}, {"leave_reason", type text}, {"gender", type text}, {"age_band", type text}, {"recruitment_source", type text}, {"location_id", Int64.Type}, {"grade_id", Int64.Type}, {"job_id", Int64.Type}, {"shift", type text}, {"manager_employee_id", Int64.Type}}, "en-GB")
in Typed

// Query: dim_grade
let
 FolderPath = "C:\PeopleAnalytics\data\",
 Source = Csv.Document(File.Contents(FolderPath & "dim_grade.csv"),[Delimiter=",",Encoding=65001,QuoteStyle=QuoteStyle.Csv]),
 Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
 Typed = Table.TransformColumnTypes(Headers, {{"grade_id", Int64.Type}, {"grade", type text}}, "en-GB")
in Typed

// Query: dim_job
let
 FolderPath = "C:\PeopleAnalytics\data\",
 Source = Csv.Document(File.Contents(FolderPath & "dim_job.csv"),[Delimiter=",",Encoding=65001,QuoteStyle=QuoteStyle.Csv]),
 Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
 Typed = Table.TransformColumnTypes(Headers, {{"job_id", Int64.Type}, {"job_family", type text}}, "en-GB")
in Typed

// Query: dim_location
let
 FolderPath = "C:\PeopleAnalytics\data\",
 Source = Csv.Document(File.Contents(FolderPath & "dim_location.csv"),[Delimiter=",",Encoding=65001,QuoteStyle=QuoteStyle.Csv]),
 Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
 Typed = Table.TransformColumnTypes(Headers, {{"location_id", Int64.Type}, {"site", type text}, {"site_type", type text}}, "en-GB")
in Typed

// Query: fact_absence
let
 FolderPath = "C:\PeopleAnalytics\data\",
 Source = Csv.Document(File.Contents(FolderPath & "fact_absence.csv"),[Delimiter=",",Encoding=65001,QuoteStyle=QuoteStyle.Csv]),
 Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
 Typed = Table.TransformColumnTypes(Headers, {{"absence_id", Int64.Type}, {"employee_id", Int64.Type}, {"location_id", Int64.Type}, {"shift", type text}, {"absence_date", type date}, {"days_lost", Int64.Type}}, "en-GB")
in Typed

// Query: fact_engagement_survey
let
 FolderPath = "C:\PeopleAnalytics\data\",
 Source = Csv.Document(File.Contents(FolderPath & "fact_engagement_survey.csv"),[Delimiter=",",Encoding=65001,QuoteStyle=QuoteStyle.Csv]),
 Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
 Typed = Table.TransformColumnTypes(Headers, {{"response_id", Int64.Type}, {"survey_date", type date}, {"location_id", Int64.Type}, {"enps_score", Int64.Type}}, "en-GB")
in Typed

// Query: fact_headcount_monthly
let
 FolderPath = "C:\PeopleAnalytics\data\",
 Source = Csv.Document(File.Contents(FolderPath & "fact_headcount_monthly.csv"),[Delimiter=",",Encoding=65001,QuoteStyle=QuoteStyle.Csv]),
 Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
 Typed = Table.TransformColumnTypes(Headers, {{"employee_id", Int64.Type}, {"snapshot_date", type date}, {"location_id", Int64.Type}, {"grade_id", Int64.Type}, {"job_id", Int64.Type}, {"shift", type text}, {"hourly_pay", type number}, {"contract_hours", Int64.Type}, {"available_days", type number}}, "en-GB")
in Typed

// Query: fact_recruitment
let
 FolderPath = "C:\PeopleAnalytics\data\",
 Source = Csv.Document(File.Contents(FolderPath & "fact_recruitment.csv"),[Delimiter=",",Encoding=65001,QuoteStyle=QuoteStyle.Csv]),
 Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
 Typed = Table.TransformColumnTypes(Headers, {{"requisition_id", Int64.Type}, {"location_id", Int64.Type}, {"job_id", Int64.Type}, {"opened_date", type date}, {"filled_date", type date}, {"recruitment_source", type text}, {"offers", Int64.Type}, {"accepted_offers", Int64.Type}}, "en-GB")
in Typed