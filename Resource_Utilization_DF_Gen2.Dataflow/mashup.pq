section Section1;
shared resourceTasks = let
    Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), Query = "SELECT seg.id, #(lf)tt.name_value, #(lf)tt.is_revenue_type, #(lf)seg.task_duration, #(lf)seg.date_task_starts AS task_date, #(lf)seg.date_canceled, #(lf)sr.resource_id, #(lf)seg.forecast_amount, #(lf)s.currency_code, #(lf)seg.is_non_revenue, #(lf)CASE WHEN sgrp.organization_id IS NOT NULL THEN sgrp.organization_id ELSE resource.organization_id END AS organization_id,  #(lf)s.state,#(lf)s.customer_display_name, s.customer_code#(lf)FROM trutesta_delivery.schedule_task_date_time seg #(lf)JOIN trutesta_delivery.task_segment_resource sr ON sr.task_segment_id = seg.id #(lf)JOIN trutesta_delivery.schedule_task t ON t.id = seg.task_id #(lf)JOIN trutesta_delivery.schedule s ON s.id = t.schedule_id #(lf)JOIN trutesta_delivery.schedule_task_type tt ON tt.id = t.task_type_id #(lf)JOIN trutesta_delivery.schedule_group sgrp ON sgrp.id = s.schedule_group_id #(lf)JOIN trutesta_resource.resource ON sr.resource_id = resource.id AND resource.status = 1 #(lf) WHERE seg.date_task_starts >= '2022-01-01' #(lf)AND seg.date_task_starts <= MAKE_DATE(CAST(EXTRACT(YEAR FROM CURRENT_DATE) AS INTEGER), 12, 31);#(lf)", CreateNavigationProperties = false])
in
    Source;
shared organizationGoals = let
    Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), Query = "SELECT organization_budget_goal.id, #(lf)organization_budget_goal.organization_id, #(lf)budget_period_instance.date_period_ends, #(lf)organization_budget_goal.currency_iso_code, #(lf)organization_budget_goal.monetary_goal #(lf)FROM trutesta_delivery_organizations.organization_budget_goal #(lf)JOIN trutesta_delivery_organizations.budget_period_instance ON organization_budget_goal.budget_period_instance_id = budget_period_instance.id#(lf)where budget_period_instance.date_period_ends >='2022-01-01'", CreateNavigationProperties = false])
in
    Source;
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-qa", "gbs-trutesta-sandbox-prod"}, DefaultValue = "gbs-trutesta-qa"];
shared time_report = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    Navigation = Source{[Schema = "trutesta_delivery", Item = "time_report"]}[Data],
    #"Changed column type" = Table.TransformColumnTypes(Navigation, {{"date_created", type date}}),
    #"Removed columns" = Table.RemoveColumns(#"Changed column type", {"created_by_name", "lastupdated_by_name"}),
    #"Filtered rows" = Table.SelectRows(#"Removed columns", each ([resource_id] <> "00000000-0000-0000-0000-000000000000")),
    #"Removed columns 1" = Table.RemoveColumns(#"Filtered rows", {"date_canceled", "date_approved", "date_declined", "task_segment_id", "date_equipment_processed", "date_activities_processed", "in_trash", "reference_id", "reference_number", "entity_type", "description", "date_submitted", "date_submitted_for"}),
  #"Filtered rows 1" = Table.SelectRows(#"Removed columns 1", each [date_created] >= #date(2022, 1, 1))
in
    #"Filtered rows 1";
shared Version = "1.0.3" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared Resource_Utilization_DF_Version = let
    Source = Version,
    #"Converted to Table" = #table(1, {{Source}}),
    #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
    #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
    #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
    #"Replace errors";
shared Resource_Utilization_DF_DBName = let
    Source = DBName,
    #"Converted to Table" = #table(1, {{Source}}),
    #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
    #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
    #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
    #"Replace errors";
shared EndOfYear = () as text =>
let

  Source = DateTime.Date( Date.EndOfYear(DateTime.LocalNow())),
  Formatted_Date=Date.ToText(Source,"yyyy-MM-dd")

in
  Formatted_Date;
shared #"Resource Capacity" = let
  sql="SELECT r.id as resourceId,  #(lf)base_working_day.working_hours_per_day as Hours,  #(lf)CAST(generated_dates.date as DATE) as Date#(lf)FROM trutesta_resource.resource r  #(lf)JOIN trutesta_resource.resource_working_time_override rwto ON rwto.resource_id = r.id  #(lf)JOIN trutesta_resource.resource_working_time_override_calendar rwtoc ON rwtoc.resource_working_time_override_id = rwto.id  #(lf)JOIN generate_series('2022-01-01', '" & EndOfYear() &"', INTERVAL '1 day') AS generated_dates(date) ON generated_dates.date BETWEEN rwto.date_start AND rwto.date_end#(lf)LEFT JOIN trutesta_resource.base_working_day #(lf)ON base_working_day.base_calendar_id = rwtoc.base_calendar_id AND base_working_day.day_of_week = EXTRACT(DOW FROM generated_dates.date) AND base_working_day.is_working_day = 1 where#(lf)base_working_day.working_hours_per_day is not null",
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), Query = sql, CreateNavigationProperties = false]),
  #"Renamed columns" = Table.RenameColumns(Source, {{"hours", "Hours"}, {"date", "Date"}}),
  #"Changed column type" = Table.TransformColumnTypes(#"Renamed columns", {{"Date", type date}})
in
  #"Changed column type";
