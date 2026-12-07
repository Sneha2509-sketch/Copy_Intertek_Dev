section Section1;
shared estimate = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_rfqs", Item = "estimate"]}[Data],
  #"Removed other columns" = Table.SelectColumns(#"Navigation 1", {"id", "tenant_id", "quote_request_id", "estimate_type_id", "name_text", "description", "amount_estimate_total", "amount_resources", "amount_products", "date_due", "date_completed", "resource_id", "date_created", "created_by_name", "date_last_updated", "lastupdated_by_name", "schedule_id", "date_sent_for_scheduling", "assumptions", "engineering_action_notes", "scheduling_notes", "date_declined", "declined_by_username", "declined_description", "date_canceled", "queue_id", "status_code", "priority_id", "responsible_resource_id", "date_in_process"})
in
  #"Removed other columns";
shared estimate_type = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_rfqs", Item = "estimate_type"]}[Data]
in
  #"Navigation 1";
shared quote_request = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_rfqs", Item = "quote_request"]}[Data],
  #"Removed other columns" = Table.SelectColumns(#"Navigation 1", {"id", "tenant_id", "quote_request_type_id", "request_priority_id", "name_text", "description", "customer_id", "customer_display_name", "sub_account_id", "date_promised", "date_completed", "date_canceled", "rfq_code", "currency_iso_code", "date_currency_saved", "amount_estimated", "amount_quoted", "amount_budgeted", "hours_budgeted", "date_created", "created_by_name", "date_last_updated", "lastupdated_by_name", "about_path", "schedule_group_id", "schedule_id", "total_samples", "date_sample_to_arrive", "date_docs_available", "requested_duration", "request_key", "date_submitted", "date_accepted", "date_declined", "date_sent_for_scheduling", "submitted_by_username", "declined_by_username", "approved_by_username", "canceled_by_username", "client_reference_number", "default_task_contact_id", "date_must_complete_by", "date_client_ready", "product_id", "finance_project_number", "owner_username", "date_client_actual_ready", "date_client_actual_estimate_ready", "date_submit_reservation", "total_estimated_hours", "reservation_comments", "schedule_reservation_id", "cost_center", "in_trash", "state", "models", "product", "project_id", "percent_actions_complete"}),
  #"Removed columns" = Table.RemoveColumns(#"Removed other columns", {"date_promised", "date_currency_saved", "date_canceled", "date_sample_to_arrive", "date_docs_available", "date_submitted", "date_accepted", "date_declined", "date_sent_for_scheduling", "date_last_updated", "date_must_complete_by", "date_client_ready", "lastupdated_by_name"})
in
  #"Removed columns";
shared quote_request_type = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_rfqs", Item = "quote_request_type"]}[Data],
  #"Removed other columns" = Table.SelectColumns(#"Navigation 1", {"is_system_type", "business_code", "request_icon", "color", "schedule_group_id", "requires_service_scoping", "task_type_id", "form_group_id", "requires_estimate", "sort_order", "is_report_revision", "is_duration_only", "lastupdated_by_name", "date_last_updated", "created_by_name", "date_created", "status", "description", "name_text", "tenant_id", "id"})
in
  #"Removed other columns";
shared request_priority = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_rfqs", Item = "request_priority"]}[Data]
in
  #"Navigation 1";
shared request_service_deliverable_instance = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_rfqs", Item = "request_service_deliverable_instance"]}[Data]
in
  #"Navigation 1";
shared service_deliverable = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_rfqs", Item = "service_deliverable"]}[Data]
in
  #"Navigation 1";
shared #"trutesta_rfqs service_type" = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_rfqs", Item = "service_type"]}[Data]
in
  #"Navigation 1";
shared QuoteRequestsDFLastUpdate = let
    Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}})
in
    #"Renamed columns";
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-qa", "gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-sandbox-prod"}, DefaultValue = "gbs-trutesta-sandbox-prod"];
shared request_service_type_instance = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  Navigation = Source{[Schema = "trutesta_rfqs", Item = "request_service_type_instance"]}[Data],
  #"Removed duplicates" = Table.Distinct(Navigation, {"quote_request_id"})
in
  #"Removed duplicates";
shared Version = "1.0.3" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared Quote_Request_DF_Version = let
  Source = Version,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
  #"Replace errors";
shared Quote_Request_DF_DBName = let
  Source = DBName,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
  #"Replace errors";
shared billing_activities = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), Query = "SELECT#(lf)  qr.id,#(lf)     qr.rfq_code,#(lf)       qrt.name_text as request_type,#(lf)       st.name_text as service_type,#(lf)       psa.account_name as organization_name,#(lf)       qr.name_text as request_name,#(lf)       qr.client_reference_number,#(lf)       qr.cost_center,#(lf)       qr.owner_username,#(lf)       qr.customer_display_name,#(lf)       segment.date_task_starts,#(lf)       segment.date_task_ends,#(lf)       tasktype.name_value           AS task_type_name,#(lf)       task.task_name,#(lf)       r.resource_name,#(lf)       schedule.shift_rate           AS amount_schedule_shift_rate,#(lf)       sg.shift_rate_amount          AS amount_sg_shift_rate,#(lf)       segment.task_duration#(lf)FROM trutesta_delivery.schedule#(lf)         JOIN trutesta_delivery.schedule_task task ON schedule.id = task.schedule_id#(lf)         JOIN trutesta_rfqs.quote_request qr on schedule.request_id = qr.id#(lf)         JOIN trutesta_rfqs.quote_request_type qrt on qr.quote_request_type_id = qrt.id#(lf)         JOIN trutesta_rfqs.request_service_type_instance rsti on qr.id = rsti.quote_request_id#(lf)         JOIN trutesta_rfqs.service_type st on rsti.service_type_id = st.id#(lf)         JOIN trutesta_customer_portal.portal_sub_account psa on psa.id = qr.sub_account_id#(lf)         JOIN trutesta_delivery.schedule_task_type tasktype ON tasktype.id = task.task_type_id#(lf)         JOIN trutesta_delivery.schedule_task_date_time segment ON task.id = segment.task_id#(lf)         JOIN trutesta_delivery.task_segment_resource resource ON resource.task_segment_id = segment.id#(lf)         JOIN trutesta_resource.resource r on resource.resource_id = r.id#(lf)         JOIN trutesta_delivery.schedule_group sg ON sg.id = schedule.schedule_group_id#(lf)order by segment.date_task_starts;", CreateNavigationProperties = false]),
  #"Renamed columns" = Table.RenameColumns(Source, {{"id", "quote_request_id"}})
in
  #"Renamed columns";
shared estimate_deliverable = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_rfqs", Item = "estimate_deliverable"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
  #"Removed columns" = Table.RemoveColumns(#"Remove columns", {"customer_product_id", "status_code", "amount_standards"}),
  #"Removed other columns" = Table.SelectColumns(#"Removed columns", {"formatted_standards", "models", "product", "shift_rate", "amount_resources", "amount_total", "lastupdated_by_name", "date_last_updated", "created_by_name", "date_created", "display_order", "comment", "name_text", "deliverable_id", "deliverable_type_id", "estimate_id", "tenant_id", "id"})
in
  #"Removed other columns";
shared estimate_standard = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_rfqs", Item = "estimate_standard"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
  #"Removed other columns" = Table.SelectColumns(#"Remove columns", {"shift_rate", "duration_hours", "duration", "estimate_deliverable_id", "lastupdated_by_name", "date_last_updated", "created_by_name", "date_created", "standard_prefix", "standard_number", "standard_edition", "standard_description", "standard_name", "standard_id", "estimate_id", "tenant_id", "id"})
in
  #"Removed other columns";
shared estimate_task = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_rfqs", Item = "estimate_task"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
  #"Removed columns" = Table.RemoveColumns(#"Remove columns", {"rate"})
in
  #"Removed columns";
