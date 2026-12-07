section Section1;
shared Certificate = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), Query = "SELECT #(lf)    c.id, #(lf)    c.tenant_id, #(lf)    c.name_text AS cert_name, #(lf)    c.description AS cert_description, #(lf)    c.customer_id, #(lf)    c.customer_display_name, #(lf)    c.customer_code, #(lf)    c.certificate_number, #(lf)    c.date_expires, #(lf)    c.date_terminated, #(lf)    c.date_canceled, #(lf)    c.date_suspended, #(lf)    c.currency_iso_code, #(lf)    c.date_created, #(lf)    c.date_issued, #(lf)    c.current_revision_id, #(lf)    c.certificate_region_id AS region_id, #(lf)    c.certification_body_id AS body_id, #(lf)    CASE #(lf)        WHEN c.state::text ~~ '%issued'::text THEN 'Issued'::character varying #(lf)        WHEN c.state::text = 'certification.state.canceled'::text THEN 'Canceled'::character varying #(lf)        ELSE c.state #(lf)    END AS status, #(lf)    c.component_test_location_id, #(lf)    c.testing_organization_id, #(lf)    c.component_testing_frequency, #(lf)    c.applicant_name,#(lf)    -- extra fields from deliverable join#(lf)    n.name_text AS deliverable_name,#(lf)    n.deliverable_state AS deliverable_status#(lf)FROM trutesta_certificate.certificate c#(lf)INNER JOIN trutesta_client_deliverable.deliverable n#(lf)    ON c.certificate_number = n.name_text;", CreateNavigationProperties = false])
in
  Source;
shared certificateTags = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), Query = "SELECT mark_to_cert.certificate_id,#(lf)tag.id AS tag_id,#(lf)tag.name_text AS tag_name#(lf)FROM trutesta_accreditation.certification_mark_tag tag_to_mark#(lf)JOIN trutesta_certificate.certification_mark mark_to_cert ON tag_to_mark.certification_mark_id = mark_to_cert.certification_mark_id#(lf)JOIN trutesta_accreditation.service_mark_tag tag ON tag_to_mark.service_mark_tag_id = tag.id", CreateNavigationProperties = false])
in
  Source;
shared certificateMarks = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), Query = "SELECT cert_mark.certificate_id, #(lf)cert_mark.certification_mark_id AS mark_id, #(lf)mark.name_text AS mark_name #(lf)FROM trutesta_certificate.certification_mark cert_mark #(lf)JOIN trutesta_accreditation.certification_mark mark ON cert_mark.certification_mark_id = mark.id ", CreateNavigationProperties = false])
in
  Source;
shared componentSummary = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), Query = "SELECT cc.id, #(lf)cc.tenant_id, #(lf)cs.certificate_id, #(lf)cc.model, #(lf)cc.name_text AS component_name, #(lf)cc.component_type, #(lf)cc.component_code, #(lf)cc.date_received, #(lf)cc.date_test_completed, #(lf)cc.date_canceled, #(lf)cc.test_status, #(lf)cc.reference_id, #(lf)cc.currency_iso_code, #(lf)cc.amount_fee, #(lf)cc.manufacturer, #(lf)cc.quantity, #(lf)cc.quantity_text, #(lf)cc.total_components_received, #(lf)cs.selection_year, #(lf)ctl.name_text AS component_test_location_name, #(lf)ccstate.name_value AS component_state_name, #(lf)cc.date_created, #(lf)cs.id AS component_selection_id, #(lf)ctl.id AS component_test_location_id, #(lf)ccstate.id AS component_state_id, #(lf)cc.actual_model_tested #(lf)FROM trutesta_certificate.critical_component cc #(lf)JOIN trutesta_certificate.component_selection cs ON cs.id = cc.component_selection_id #(lf)JOIN trutesta_certificate.component_test_location ctl ON ctl.id = cc.component_test_location_id #(lf)JOIN trutesta_statemachine.workflow_definition_state ccstate ON ccstate.id = cc.state_id", CreateNavigationProperties = false])
in
  Source;
shared certificate_critical_component = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_certificate", Item = "certificate_critical_component"]}[Data]
in
  #"Navigation 1";
shared component_test_location = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_certificate", Item = "component_test_location"]}[Data]
in
  #"Navigation 1";
shared certificate_region = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_accreditation", Item = "certificate_region"]}[Data]
in
  #"Navigation 1";
shared certification_body = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_accreditation", Item = "certification_body"]}[Data]
in
  #"Navigation 1";
shared ComponentDFLastUpdate = let
    Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}})
in
    #"Renamed columns";
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-qa", "gbs-trutesta-sandbox-prod"}, DefaultValue = "gbs-trutesta-sandbox-prod"];
shared Version = "1.0.5" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared Component_DF_Version = let
  Source = Version,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
  #"Replace errors";
shared Component_DF_DBName = let
  Source = DBName,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
  #"Replace errors";
shared certificate_model = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_certificate", Item = "certificate_model"]}[Data],
  #"Removed other columns" = Table.SelectColumns(#"Navigation 1", {"id", "certificate_id", "model_name"})
in
  #"Removed other columns";
shared certificate_product = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_certificate", Item = "certificate_product"]}[Data],
  #"Removed other columns" = Table.SelectColumns(#"Navigation 1", {"id", "certificate_id", "product_name"})
in
  #"Removed other columns";
shared critical_component_log = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_certificate", Item = "critical_component_log"]}[Data],
   #"Removed other columns" = Table.SelectColumns(#"Navigation 1", {"id", "critical_component_id", "event_name", "date_processed", "processed_by_username", "comments", "date_created", "reason"}),
  #"Filtered rows" = Table.SelectRows(#"Removed other columns", each [date_processed] > #datetime(2000, 1, 1, 0, 0, 0)),
  #"Filtered rows 1" = Table.SelectRows(#"Filtered rows", each ([event_name] = "criticalcomponent.status.canceled")),
  #"Removed columns" = Table.RemoveColumns(#"Filtered rows 1", {"date_processed"}),
  #"Sorted rows" = Table.Sort(#"Removed columns", {{"date_created", Order.Ascending}}),
  #"Added index" = Table.AddIndexColumn(#"Sorted rows", "Index", 1, 1, Int64.Type),
  #"Renamed columns" = Table.RenameColumns(#"Added index", {{"Index", "sequence_number"}})
in
  #"Renamed columns";
shared critical_component_log_last_created = let
  Source = critical_component_log,
  #"Grouped rows" = Table.Group(Source, {"critical_component_id"}, {{"Index", each List.Max([sequence_number]), type nullable Int64.Type}}),
  #"Merged queries" = Table.NestedJoin(#"Grouped rows", {"Index"}, critical_component_log, {"sequence_number"}, "critical_component_log", JoinKind.LeftOuter),
  #"Expanded critical_component_log" = Table.ExpandTableColumn(#"Merged queries", "critical_component_log", {"event_name", "processed_by_username", "comments", "reason"}, {"event_name", "processed_by_username", "comments", "reason"})
in
  #"Expanded critical_component_log";
