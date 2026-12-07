section Section1;
shared Shipments = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "sample"]}[Data],
    RemoveColumns = Table.SelectColumns(#"Navigation 1", {"id", "name_text", "description", "reference_number", "customer_id", "total_pieces", "shipment_carrier_id", "package_type_id", "shipment_location_id", "date_created", "date_last_updated", "shipment_disposition_type_id", "date_shipped", "date_received", "date_destroyed", "shipping_account_no", "currency_iso_code", "dimension_unit_id", "height", "width", "depth", "date_cancelled", "customer_display_name", "total_requested", "disposition_instructions", "disposal_tracking_number", "disposal_comments", "status_name", "customer_code", "in_trash", "organization_id", "tracking_number", "shipment_type_id", "facility_id", "internal_id", "transfer_location_when_received_id", "required_storage_condition_type_instructions"})
in
    RemoveColumns;
shared sample_condition_type = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "sample_condition_type"]}[Data]
in
    #"Navigation 1";
shared sample_disposition_type = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "sample_disposition_type"]}[Data]
in
    #"Navigation 1";
shared sample_location = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "sample_location"]}[Data],
    #"Removed other columns" = Table.SelectColumns(#"Navigation 1", {"id", "tenant_id", "name_text", "description", "business_code", "status", "date_created", "created_by_name", "date_last_updated", "lastupdated_by_name", "organization_id", "facility_id", "is_default_location", "sample_location_type_id", "group_notification_email_address"})
in
    #"Removed other columns";
shared Sample_old = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "sample_piece"]}[Data],
    #"Removed other columns" = Table.SelectColumns(#"Navigation 1", {"id", "tenant_id", "shipment_id", "damage_type_id", "piece_id", "description", "sequence_order", "date_created", "created_by_name", "date_last_updated", "lastupdated_by_name", "shipment_location_id", "disposition_type_id", "date_shipped", "date_received", "date_destroyed", "weight_unit_id", "weight", "fee", "image_identifier", "image_identifier_file_name", "date_cancelled", "organization_id", "status_code", "about_path", "in_trash", "disposition_formatted_address", "disposition_instructions", "disposition_account_no", "disposition_shipping_carrier_id", "disposition_payment_method_id", "date_state", "date_disposition_requested", "facility_id", "dispose_in_duration", "date_scheduled_disposition", "serial_no", "model_no", "required_storage_condition_type_id", "required_storage_condition_type_instructions", "sample_type", "parent_sample_piece_id", "has_links", "sample_location_place_id", "search_piece_id"})
in
    #"Removed other columns";
shared shipment_type = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "shipment_type"]}[Data]
in
    #"Navigation 1";
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-qa", "gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-sandbox-prod"}, DefaultValue = "gbs-trutesta-qa"];
shared Version = "1.0.7" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared Sample_Tracker_DF_Version = let
    Source = Version,
    #"Converted to Table" = #table(1, {{Source}}),
    #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
    #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
    #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
    #"Replace errors";
shared Sample_Tracker_DF_DBName = let
    Source = DBName,
    #"Converted to Table" = #table(1, {{Source}}),
    #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
    #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
    #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
    #"Replace errors";
shared sample_location_place = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "sample_location_place"]}[Data]
in
    #"Navigation 1";
shared shipment_carrier = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "shipment_carrier"]}[Data]
in
    #"Navigation 1";
shared facility = let
    Source = PostgreSQL.Database("localhost",DBName, [CreateNavigationProperties = false]),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "facility"]}[Data]
in
    #"Navigation 1";
shared storage_condition_type = let
    Source = PostgreSQL.Database("localhost",DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "storage_condition_type"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
    #"Remove columns";
shared sample_disposition_log = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "sample_disposition_log"]}[Data],
    #"Removed columns" = Table.RemoveColumns(#"Navigation 1", {"site_id", "customer_id", "customer_display_name", "customer_code", "sample_id"}),
    #"Filtered rows" = Table.SelectRows(#"Removed columns", each ([status_code] <> "sample.disposition.state.pending.customer.pickup"))
in
    #"Filtered rows";
shared sample_disposition_log_shipment_piece_instance = let
    Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT sample_disposition_log_shipment_piece_instance.sample_disposition_log_id,sample_disposition_log_shipment_piece_instance.shipment_piece_id FROM trutesta_sampletracker.sample_disposition_log_shipment_piece_instance#(lf)inner join trutesta_sampletracker.sample_disposition_log on sample_disposition_log_shipment_piece_instance.sample_disposition_log_id = sample_disposition_log.id#(lf)and (sample_disposition_log.status_code = 'sample.disposition.state.pending' or sample_disposition_log.status_code = 'sample.disposition.state.disposed')", CreateNavigationProperties = false])
in
    Source;
shared sample_audit = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "sample_audit"]}[Data]
in
    #"Navigation 1";
shared chain_of_custody_sample_piece = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "chain_of_custody_sample_piece"]}[Data]
in
    #"Navigation 1";
shared custody_audit_event_policy = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "custody_audit_event_policy"]}[Data]
in
    #"Navigation 1";
shared package_type = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    #"Navigation 1" = Source{[Schema = "trutesta_sampletracker", Item = "package_type"]}[Data]
in
    #"Navigation 1";
shared #"Sample Audit Daily" = let
    Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT id, NOW() as current_date, status_code  FROM trutesta_sampletracker.sample_piece#(lf)", CreateNavigationProperties = false])
in
    Source;
shared LastAuditTransfer = let
  Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT #(lf)    sample_piece_id,#(lf)    MAX(date_created) AS Date_Transferred#(lf)FROM trutesta_sampletracker.sample_audit#(lf)WHERE event_name = 'sample.piece.event.transfer'#(lf)GROUP BY sample_piece_id;", CreateNavigationProperties = false])
in
  Source;
shared Samples = let
  Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT#(lf)    s.id,#(lf)    s.tenant_id,#(lf)    s.shipment_id,#(lf)    s.damage_type_id,#(lf)    s.piece_id,#(lf)    s.description,#(lf)    s.sequence_order,#(lf)    s.date_created,#(lf)    s.created_by_name,#(lf)    s.date_last_updated,#(lf)    s.lastupdated_by_name,#(lf)    s.shipment_location_id,#(lf)    s.disposition_type_id,#(lf)    s.date_shipped,#(lf)    s.date_received,#(lf)    s.date_destroyed,#(lf)    s.weight_unit_id,#(lf)    s.weight,#(lf)    s.fee,#(lf)    s.image_identifier,#(lf)    s.image_identifier_file_name,#(lf)    s.date_cancelled,#(lf)    s.organization_id,#(lf)    s.status_code,#(lf)    s.about_path,#(lf)    s.in_trash,#(lf)    s.disposition_formatted_address,#(lf)    s.disposition_instructions,#(lf)    s.disposition_account_no,#(lf)    s.disposition_shipping_carrier_id,#(lf)    s.disposition_payment_method_id,#(lf)    s.date_state,#(lf)    s.date_disposition_requested,#(lf)    s.facility_id,#(lf)    s.dispose_in_duration,#(lf)    s.date_scheduled_disposition,#(lf)    s.serial_no,#(lf)    s.model_no,#(lf)    s.required_storage_condition_type_id,#(lf)    s.required_storage_condition_type_instructions,#(lf)    s.sample_type,#(lf)    s.parent_sample_piece_id,#(lf)    s.has_links,#(lf)    s.sample_location_place_id,#(lf)    s.search_piece_id,#(lf)    lat.Date_Transferred#(lf)FROM trutesta_sampletracker.sample_piece s#(lf)LEFT JOIN (#(lf)    SELECT sample_piece_id, MAX(date_created) AS Date_Transferred#(lf)    FROM trutesta_sampletracker.sample_audit#(lf)    WHERE event_name = 'sample.piece.event.transfer'#(lf)    GROUP BY sample_piece_id#(lf)) lat#(lf)    ON s.id = lat.sample_piece_id;", CreateNavigationProperties = false])
in
  Source;
