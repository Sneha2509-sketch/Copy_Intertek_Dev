section Section1;
shared schedule_task_type = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_delivery", Item = "schedule_task_type"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
    RemovedColumns = Table.SelectColumns(#"Remove columns", {"id", "name_value", "description", "status", "date_created", "is_internal_task_type", "supports_reviews", "is_client_action", "is_revenue_type", "requires_dependent_resource", "task_action_id", "supports_kpi", "requires_order_updates", "default_duration", "show_as_available", "is_event_type", "allow_conflicts", "review_sla_id"})
in
    RemovedColumns;
shared ScheduleDFLastUpdate = let
    Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}})
in
    #"Renamed columns";
shared work_queue_tag_instance = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_delivery_organizations", Item = "work_queue_tag_instance"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
    #"Remove columns";
shared deliverable_reason = let
    Source = PostgreSQL.Database("localhost", DBName),
    Navigation = Source{[Schema = "trutesta_client_deliverable", Item = "deliverable_reason"]}[Data],
    RemovecComplexolumns = Table.RemoveColumns(Navigation, Table.ColumnsOfType(Navigation, {type table, type record, type list, type nullable binary, type binary, type function})),
    RemovedColumns = Table.SelectColumns(RemovecComplexolumns, {"id", "name_text", "business_code", "description", "status", "category", "date_created", "date_last_updated"})
in
    RemovedColumns;
shared schedule_group = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_delivery", Item = "schedule_group"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
    RemovedColumns = Table.SelectColumns(#"Remove columns", {"id", "name_value", "description", "business_code", "status", "date_created", "date_last_updated", "organization_id"})
in
    RemovedColumns;
shared schedule = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_delivery", Item = "schedule"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
    #"Filtered rows" = Table.SelectRows(#"Remove columns", each [date_created] >= #datetime(2022, 1, 1, 0, 0, 0)),
    RemovedColumns = Table.SelectColumns(#"Filtered rows", {"id", "name_text", "description", "date_scheduled_start", "date_scheduled_complete", "status", "date_created", "date_last_updated", "parent_task_id", "currency_code", "entity_reference_code", "customer_code", "customer_display_name", "date_schedule_confirmed", "date_schedule_canceled", "customer_id", "date_actual_complete", "amount_revenue", "is_schedule_tentative", "override_standard_working_time", "schedule_group_id", "date_actual_ready", "shift_rate", "date_client_ready", "project_scope", "equipment_under_test", "request_id", "request_reference_number", "date_deliverables_due", "total_estimated_hours", "reservation_comments", "schedule_resource_id", "test_plan_id", "estimated_by_resource_id", "requires_deliverable_to_complete", "total_scheduled_tasks", "date_release_activities", "state", "project_id", "in_trash", "models", "total_hold_days", "deliverable_customer_id", "deliverable_customer_display_name", "deliverable_customer_code", "schedule_health"})
in
    RemovedColumns;
shared schedule_task_date_time = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_delivery", Item = "schedule_task_date_time"]}[Data],
    #"Filtered rows" = Table.SelectRows(#"Navigation 1", each [date_created] >= #datetime(2022, 1, 1, 0, 0, 0)),
    RemovedColumns = Table.SelectColumns(#"Filtered rows", {"id", "date_task_starts", "date_task_ends", "task_id", "name_value", "description", "task_duration", "task_time_unit", "date_created", "date_last_updated", "is_datetime_locked", "date_currency_saved", "forecast_amount", "currency_iso_code", "date_canceled", "is_forecast_dirty", "exclude_forecast", "date_task_segment_forecast", "is_non_revenue", "exclude_forecast_comment", "non_revenue_duration", "date_actual_complete", "repeat_id", "is_client_on_site", "is_resource_off_site", "contact_id", "base_calendar_id", "timezone", "color", "icons", "lost_shift_reason_id", "lost_shift_comments", "lost_shift_hours", "lost_shift_origin", "color_fg", "original_task_duration", "original_time_unit", "service_deliverable_instance_id"})
in
    RemovedColumns;
shared schedule_kpi = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_delivery", Item = "schedule_kpi"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
    #"Filtered rows" = Table.SelectRows(#"Remove columns", each [date_created] >= #datetime(2022, 1, 1, 0, 0, 0)),
    RemovedColumns = Table.SelectColumns(#"Filtered rows", {"id", "schedule_id", "task_id", "date_actual_start", "date_created", "date_last_updated"})
in
    RemovedColumns;
shared review_result = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_delivery", Item = "review_result"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
    RemovedColumns = Table.SelectColumns(#"Remove columns", {"id", "name_value", "description", "status", "date_created", "date_last_updated", "grade"})
in
    RemovedColumns;
shared work_queue = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_delivery_organizations", Item = "work_queue"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
    RemovedColumns = Table.SelectColumns(#"Remove columns", {"id", "name_text", "business_code", "description", "status", "is_public", "is_pull", "date_created", "date_last_updated", "application_id", "work_queue_entry_priority_id", "notification_group_id", "sla_queue_time", "sla_complete_time"})
in
    RemovedColumns;
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-qa", "gbs-trutesta-sandbox-prod"}, DefaultValue = "gbs-trutesta-qa"];
shared Version = "1.1.1" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared #"Schedule DF Version" = let
    Source = Version,
    #"Converted to Table" = #table(1, {{Source}}),
    #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
    #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
    #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
    #"Replace errors";
shared #"Schedule DF DBName" = let
    Source = DBName,
    #"Converted to Table" = #table(1, {{Source}}),
    #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
    #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
    #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
    #"Replace errors";
shared TPQ = let
    Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 5, 0), Query = "select -- count(*)#(lf)    r.resource_name as engineer#(lf)    ,r.organization_id as engineer_organization_id#(lf)    , rv.resource_name as reviewer#(lf)    ,sdi.name_value as report, schedule.entity_reference_code as project#(lf)    ,tsk.date_approved_by_certification#(lf)    ,rr.name_value as recomendation#(lf)   ,std.standard_name, std.standard_description,#(lf)tsk.date_approved,tsk.date_created,tsk.total_hold_days,tsk.total_hold_days_reviewer,tsk.total_review_iterations,#(lf)sd.name_value as report_type#(lf)from trutesta_delivery.schedule_task tsk#(lf)inner join trutesta_delivery.schedule on tsk.schedule_id = schedule.id#(lf)inner join trutesta_delivery.task_deliverable_instance tdi on tsk.id = tdi.schedule_task_id#(lf)inner join trutesta_delivery.review_result rr on tsk.review_result_id = rr.id#(lf)inner join trutesta_delivery.service_deliverable_instance sdi on tdi.service_deliverable_instance_id = sdi.id#(lf)inner join trutesta_delivery.service_deliverable_instance_standard std on sdi.id = std.service_deliverable_instance_id#(lf)inner join trutesta_delivery.service_deliverable sd on sdi.service_deliverable_id = sd.id#(lf)inner join trutesta_resource.resource r on r.id = tsk.responsible_resource_id#(lf)inner join trutesta_resource.resource rv on rv.id = tsk.reviewer_resource_id#(lf)inner join trutesta_delivery_organizations.organization org on org.id = r.organization_id#(lf)where date_approved_by_certification is not null#(lf)and tsk.status_code = 'task.review.status.approved'", CreateNavigationProperties = false]),
    #"Changed column type" = Table.TransformColumnTypes(Source, {{"date_approved", type date}})
in
    #"Changed column type";
shared work_queue_resource = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_delivery_organizations", Item = "work_queue_resource"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
    #"Remove columns";
shared schedule_task = let
    Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT schedule_task.id,#(lf)schedule_task.tenant_id,#(lf)schedule_task.schedule_id, #(lf)schedule_task.task_name, #(lf)schedule_task.task_id, #(lf)schedule_task.description,#(lf)schedule_task.date_created, #(lf)schedule_task.date_last_updated,  #(lf)schedule_task.task_reference_id,  #(lf)schedule_task.task_type_id,#(lf)schedule_task.amount_forecast, #(lf)schedule_task.date_promised_complete, #(lf)schedule_task.parent_task_id, #(lf)schedule_task.date_actual_complete, #(lf)schedule_task.date_approved, #(lf)schedule_task.date_rejected,  #(lf)schedule_task.is_scheduled,  #(lf)schedule_task.date_task_starts, #(lf)schedule_task.date_task_ends, #(lf)schedule_task.date_actual_ready, #(lf)schedule_task.date_client_ready, #(lf)schedule_task.total_pcds,   #(lf)schedule_task.grade, #(lf)schedule_task.date_submitted, #(lf)schedule_task.review_result_id, #(lf)schedule_task.date_queued_to_certification, #(lf)schedule_task.date_approved_by_certification, #(lf)schedule_task.date_declined_by_certification,#(lf)schedule_task.responsible_resource_id, #(lf)schedule_task.reviewer_resource_id, #(lf)schedule_task.status_code, #(lf)schedule_task.total_review_iterations, #(lf)schedule_task.total_hold_days, #(lf)schedule_task.date_paused, #(lf)schedule_task.total_hold_days_reviewer, #(lf)schedule_task.date_original_submitted, #(lf)schedule_task.total_certification_rejections,  #(lf)schedule_task.in_trash,  #(lf)schedule_task.date_of_state,#(lf)schedule_task.latest_comment,#(lf)service_deliverable.is_type_certification,#(lf)service_deliverable_instance.is_revision,#(lf)service_deliverable_instance.receiving_customer_display_name AS Receiving_Customer,#(lf)service_deliverable_instance.name_value AS Report,#(lf)service_deliverable.name_value As ReportType,#(lf)case#(lf)#(tab) #(tab)when (service_deliverable_instance.date_last_updated >= service_deliverable.date_last_updated) and (service_deliverable_instance.date_last_updated > schedule_task.date_last_updated) then service_deliverable_instance.date_last_updated#(lf)#(tab) #(tab)when (service_deliverable_instance.date_last_updated < service_deliverable.date_last_updated) and (service_deliverable.date_last_updated > schedule_task.date_last_updated) then service_deliverable.date_last_updated#(lf)#(tab)#(tab)when service_deliverable.date_last_updated > schedule_task.date_last_updated then service_deliverable.date_last_updated#(lf)#(tab)#(tab)else schedule_task.date_last_updated#(lf)#(tab)#(tab)end as date_task_last_updated#(lf)#(tab)FROM trutesta_delivery.schedule_task #(lf)#(lf)JOIN trutesta_delivery.task_deliverable_instance ON task_deliverable_instance.schedule_task_id = schedule_task.id#(lf)     JOIN trutesta_delivery.service_deliverable_instance ON task_deliverable_instance.service_deliverable_instance_id = service_deliverable_instance.id#(lf)#(tab) JOIN trutesta_delivery.service_deliverable ON service_deliverable_instance.service_deliverable_id = service_deliverable.id#(lf)WHERE schedule_task.parent_task_id IS NOT NULL and schedule_task.in_trash_can = 0#(lf)", CreateNavigationProperties = false]),
    #"Changed column type" = Table.TransformColumnTypes(Source, {{"is_type_certification", type logical}, {"is_revision", type logical}})
in
    #"Changed column type";
shared LastTaskEvents = let
    Source = schedule_task_comment,
    eventList=Table.ToList(EventsToInclude),
    #"Filtered Rows"=if List.IsEmpty(eventList) then Source else Table.SelectRows(Source,each(List.Contains(eventList,[event_name]))),
    #"Removed Other Columns" = Table.SelectColumns(#"Filtered Rows",{"task_id", "date_created"}),
    #"Grouped Rows" = Table.Group(#"Removed Other Columns", {"task_id"}, {{"MaxDateCreated", each List.Max([date_created]), type nullable date}}),
    #"Merged Queries" = Table.NestedJoin(#"Grouped Rows", {"MaxDateCreated"}, schedule_task_comment, {"date_created"}, "TaskEvents", JoinKind.LeftOuter),
    #"Expanded TaskEvents" = Table.ExpandTableColumn(#"Merged Queries", "TaskEvents", {"event_name", "sequence_number"}, {"event_name", "sequence_number"}),
    #"Renamed Columns1" = Table.RenameColumns(#"Expanded TaskEvents",{{"MaxDateCreated", "date_created"}}),
    #"Renamed Columns" = Table.RenameColumns(#"Renamed Columns1",{{"date_created", "Date Last Actioned"}}),
  #"Changed column type" = Table.TransformColumnTypes(#"Renamed Columns", {{"Date Last Actioned", type datetime}})
in
    #"Changed column type";
shared EventsToInclude = let
    Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("dZDBCsIwEET/pWd/QqOeBKWCl9LDNhnDStyWbYz494oiNCW9vpmdWaZpKkViPNfDoH2Cq9rVHG1eBhr5ypYi91JwnCCOxS/ZDIlFyLKNgmJGtrCBJUPQGjSO7HO8J/6EXSiwmzcdqPv/tEuQOJGOyp6FwvnR3XkqFDtq3GBjES3P8Yv+XrVv", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Event_Name = _t])
in
    Source;
shared #"Technical Review Rejections" = let
    Source = schedule_task_comment_old,
    #"Filtered rows" = Table.SelectRows(Source, each ([event_name] = "reviewRejected")),
    #"Removed columns" = Table.RemoveColumns(#"Filtered rows", {"deliverable_reason_id", "revision_id",  "category", "date_created"}),
    #"Grouped rows" = Table.Group(#"Removed columns", {"task_id"}, {{"Technical Rejections", each Table.RowCount(_), Int64.Type}})
in
    #"Grouped rows";
shared #"schedule_task with rejections" = let
    Source = schedule_task,
    #"Merged queries" = Table.NestedJoin(Source, {"id"}, #"Technical Review Rejections", {"task_id"}, "Technical Review Rejections", JoinKind.LeftOuter),
    #"Expanded Technical Review Rejections" = Table.ExpandTableColumn(#"Merged queries", "Technical Review Rejections", {"Technical Rejections"}, {"Technical Rejections"}),
    #"Replaced value" = Table.ReplaceValue(#"Expanded Technical Review Rejections", null, 0, Replacer.ReplaceValue, {"Technical Rejections"})
in
    #"Replaced value";
shared #"Technical Rejections" = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_delivery", Item = "schedule_task_comment"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
    #"Filtered rows" = Table.SelectRows(#"Remove columns", each [category] = "audit.category.event"),
    #"Filtered rows 1" = Table.SelectRows(#"Filtered rows", each [event_name] <> "reviewReceivingCustomerChanged" and [event_name] <> "reviewAcknowledgeTransfer"),
    #"Filtered rows 2" = Table.SelectRows(#"Filtered rows 1", each [date_created] >= #datetime(2022, 1, 1, 0, 0, 0)),
    RemovedColumns = Table.SelectColumns(#"Filtered rows 2", {"id", "task_id", "task_comment", "date_created", "date_last_updated", "category", "original_status", "transition_to_status", "event_name", "deliverable_reason_id", "revision_id"}),
    #"Filtered rows 3" = Table.SelectRows(RemovedColumns, each ([event_name] = "reviewRejected")),
    #"Removed columns" = Table.RemoveColumns(#"Filtered rows 3", {"deliverable_reason_id", "revision_id", "date_last_updated", "date_created", "task_comment", "category", "original_status", "transition_to_status"}),
    #"Grouped rows" = Table.Group(#"Removed columns", {"task_id"}, {{"Total Technical Rejections", each Table.RowCount(_), Int64.Type}})
in
    #"Grouped rows";
shared schedule_task_comment = let
    Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 5, 0), Query = "SELECT  ""id"", ""task_id"", ""date_created"", ""category"", ""event_name"", ""deliverable_reason_id"", ""revision_id"",""sequence_number"" #(lf)FROM trutesta_delivery.schedule_task_comment #(lf)where (category = 'audit.category.event' and event_name not in ('reviewReceivingCustomerChanged', 'reviewAcknowledgeTransfer')) #(lf)or (category = 'audit.category.error' and event_name = 'reviewFailedValidation')", CreateNavigationProperties = false])
in
    Source;
shared #"System Failures" = let
    Source = schedule_task_comment,
    #"Filtered rows" = Table.SelectRows(Source, each ([event_name] = "reviewFailedValidation") and ([category] = "audit.category.error")),
    #"Removed other columns" = Table.SelectColumns(#"Filtered rows", {"task_id", "event_name"}),
    #"Grouped rows" = Table.Group(#"Removed other columns", {"task_id"}, {{"System Failures", each Table.RowCount(_), Int64.Type}})
in
    #"Grouped rows";
shared schedule_task_tag = let
    Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT tsk.id, service_deliverable_tag.name_text as tag #(lf)from trutesta_delivery.schedule_task tsk#(lf)inner join trutesta_delivery.task_deliverable_instance tdi on tsk.id = tdi.schedule_task_id#(lf)inner join trutesta_delivery.service_deliverable_instance sdi on tdi.service_deliverable_instance_id = sdi.id#(lf)inner join trutesta_delivery.service_deliverable_instance_tag sdit on sdi.id = sdit.service_deliverable_instance_id#(lf)inner join trutesta_delivery.service_deliverable_tag on sdit.service_deliverable_tag_id = service_deliverable_tag.id", CreateNavigationProperties = false])
in
    Source;
shared schedule_task_aggregated_tags = let
    Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 5, 0), Query = "SELECT schedule_task.id AS task_id,#(lf)    STRING_AGG(service_deliverable_tag.name_text, ', 'ORDER BY service_deliverable_tag.name_text) AS tags#(lf)FROM trutesta_delivery.schedule_task#(lf)INNER JOIN trutesta_delivery.task_deliverable_instance on schedule_task.id = task_deliverable_instance.schedule_task_id#(lf)INNER JOIN trutesta_delivery.service_deliverable_instance on task_deliverable_instance.service_deliverable_instance_id = service_deliverable_instance.id#(lf)INNER JOIN trutesta_delivery.service_deliverable_instance_tag on service_deliverable_instance.id = service_deliverable_instance_tag.service_deliverable_instance_id#(lf)INNER JOIN trutesta_delivery.service_deliverable_tag on service_deliverable_instance_tag.service_deliverable_tag_id = service_deliverable_tag.id#(lf)GROUP BY schedule_task.id", CreateNavigationProperties = false])
in
    Source;
shared task_segment_resource = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_delivery", Item = "task_segment_resource"]}[Data]
in
    #"Navigation 1";
shared RangeStart = let RangeStart = #datetime(0001,01,01,00,00,00) meta [IsParameterQuery=true, List={}, Type="DateTime", IsParameterQueryRequired=true, Description="autogenerated_for_incremental_refresh"] in RangeStart;
shared RangeEnd = let RangeEnd = #datetime(9999,12,31,23,59,59) meta [IsParameterQuery=true, List={}, Type="DateTime", IsParameterQueryRequired=true, Description="autogenerated_for_incremental_refresh"] in RangeEnd;
shared schedule_task_comment_old = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_delivery", Item = "schedule_task_comment"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
    #"Filtered rows" = Table.SelectRows(#"Remove columns", each [category] = "audit.category.event"),
    #"Filtered rows 1" = Table.SelectRows(#"Filtered rows", each [event_name] <> "reviewReceivingCustomerChanged" and [event_name] <> "reviewAcknowledgeTransfer"),
    RemovedColumns = Table.SelectColumns(#"Filtered rows 1", {"id", "task_id", "date_created", "category", "event_name", "deliverable_reason_id", "revision_id","sequence_number"})
in
    RemovedColumns;
