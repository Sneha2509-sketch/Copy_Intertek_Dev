section Section1;
shared equipment = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  Navigation = Source{[Schema = "trutesta_equipment", Item = "equipment"]}[Data],
  #"Removed other columns" = Table.SelectColumns(Navigation, {"id", "tenant_id", "equipment_type_id", "equipment_location_id", "resource_id", "name_text", "description", "status", "manufacturer_name", "model_no", "serial_no", "date_created", "created_by_name", "date_last_updated", "lastupdated_by_name", "about_path", "organization_id", "date_active", "date_retired", "date_offline", "in_trash", "service_alert_message", "current_usage", "status_code", "auto_recommend_maintenance", "asset_tag", "equipment_load_job_id", "verify_before_use", "maintenance_schedule_state", "calibration_category_id", "is_externally_managed", "available_timesheet", "department_id"}),
  #"Removed columns" = Table.RemoveColumns(#"Removed other columns", { "created_by_name", "date_last_updated", "lastupdated_by_name", "about_path"}),
  #"Filtered rows" = Table.SelectRows(#"Removed columns", each ([calibration_category_id] <> null))
in
  #"Filtered rows";
shared equipment_log = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  Navigation = Source{[Schema = "trutesta_equipment", Item = "equipment_log"]}[Data],
  #"Removed columns" = Table.RemoveColumns(Navigation, {"created_by_name", "lastupdated_by_name"})
in
  #"Removed columns";
shared equipment_type = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  Navigation = Source{[Schema = "trutesta_equipment", Item = "equipment_type"]}[Data],
  #"Removed columns" = Table.RemoveColumns(Navigation, {"service_checklist_id"}),
  #"Removed other columns" = Table.SelectColumns(#"Removed columns", {"id", "tenant_id", "name_text", "description", "status", "date_created", "date_last_updated", "tag_scheme_id"})
in
  #"Removed other columns";
shared equipment_last_update = let
    Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}})
in
    #"Renamed columns";
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-qa", "gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-sandbox-prod"}, DefaultValue = "gbs-trutesta-sandbox"];
shared #"equipment_calibration(old)" = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  Navigation = Source{[Schema = "trutesta_equipment", Item = "equipment_calibration"]}[Data],
  #"Removed other columns" = Table.SelectColumns(Navigation, {"id", "tenant_id", "equipment_id", "calibration_date",  "calibration_result", "date_created", "created_by_name", "date_last_updated", "lastupdated_by_name", "notes", "date_sent_for_calibration", "date_service_due", "date_service_completed", "date_service_canceled", "about_path", "service_type_id", "service_result_id", "currency_iso_code", "service_fee", "invoice_number", "status_code", "maintenance_schedule_id"}),
  #"Removed other columns 1" = Table.SelectColumns(#"Removed other columns", {"maintenance_schedule_id", "status_code", "service_fee", "currency_iso_code", "service_result_id", "service_type_id", "date_service_canceled", "date_service_completed", "date_service_due", "date_sent_for_calibration", "date_last_updated", "date_created", "calibration_result",  "calibration_date", "equipment_id", "tenant_id", "id"}),
  #"Filtered rows" = Table.SelectRows(#"Removed other columns 1", each ([service_type_id] <> null))
in
  #"Filtered rows";
shared Version = "1.0.4" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared Equipment_DF_Version = let
  Source = Version,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
  #"Replace errors";
shared Equipment_DF_DBName = let
  Source = DBName,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
  #"Replace errors";
shared calibration_category = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_equipment", Item = "calibration_category"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
  #"Removed other columns" = Table.SelectColumns(#"Remove columns", {"id", "tenant_id", "name_text", "business_code", "description", "status", "date_created", "date_last_updated", "calibration_source", "calibration_frequency", "verify_before_use", "max_calibration_interval", "calibration_service_type_id", "requires_calibration"})
in
  #"Removed other columns";
shared maintenance_schedule = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_equipment", Item = "maintenance_schedule"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
  #"Removed other columns" = Table.SelectColumns(#"Remove columns", {"id", "tenant_id", "equipment_id", "service_type_id", "frequency_unit", "frequency", "instructions", "date_created", "date_last_updated", "is_internal", "date_calculated_service_due", "status_code"})
in
  #"Removed other columns";
shared service_type = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_equipment", Item = "service_type"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
  #"Removed other columns" = Table.SelectColumns(#"Remove columns", {"id", "tenant_id", "name_text", "description", "status", "date_created", "date_last_updated", "business_code", "is_type_calibration", "calibration_category_id"})
in
  #"Removed other columns";
shared equipment_calibration = let
  Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT#(lf)  ec.id,#(lf)  ec.tenant_id,#(lf)  ec.equipment_id,#(lf)  ec.calibration_date,#(lf)  ec.calibration_result,#(lf)  ec.date_created,#(lf)  ec.date_sent_for_calibration,#(lf)  ec.date_service_due,#(lf)  ec.date_service_completed,#(lf)  ec.date_service_canceled,#(lf)  ec.service_type_id,#(lf)  ec.service_result_id,#(lf)  ec.currency_iso_code,#(lf)  ec.service_fee,#(lf)  ec.status_code,#(lf)ec.maintenance_schedule_id,#(lf)ec.compliance_status#(lf)FROM trutesta_equipment.equipment_calibration ec#(lf)JOIN trutesta_equipment.equipment e ON ec.equipment_id = e.id#(lf)WHERE ec.service_type_id IS NOT NULL#(lf)  AND e.calibration_category_id IS NOT NULL;#(lf)", CreateNavigationProperties = false])
in
  Source;
shared equipment_checkout_log = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_equipment", Item = "equipment_checkout_log"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
  #"Remove columns";
shared equipment_checkout_type = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_equipment", Item = "equipment_checkout_type"]}[Data]
in
  #"Navigation 1";
shared equipment_condition = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_equipment", Item = "equipment_condition"]}[Data]
in
  #"Navigation 1";
shared service_result = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_equipment", Item = "service_result"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
  #"Remove columns";
shared equipment_location = let
  Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT #(lf)    el.id,#(lf)    el.name_text,#(lf)el.site_id,#(lf)    el.equipment_location_type_id,#(lf)    elt.name_text AS location_type#(lf)  #(lf)FROM trutesta_equipment.equipment_location el#(lf)JOIN trutesta_equipment.equipment_location_type elt#(lf)    ON el.equipment_location_type_id = elt.id#(lf)WHERE elt.name_text = 'Location' and el.status=1;", CreateNavigationProperties = false])
in
  Source;
shared Department = let
  Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT id, name_text, site_id#(lf)from trutesta_equipment.equipment_location el#(lf)WHERE el.equipment_location_type_id#(lf)IN (SELECT DEPARTMENT_LOCATION_TYPE_ID FROM trutesta_equipment.equipment_policy where is_global_default = 1)", CreateNavigationProperties = false])
in
  Source;
shared equipment_source = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_equipment", Item = "equipment_source"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
  #"Remove columns";
