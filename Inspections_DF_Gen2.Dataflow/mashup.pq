section Section1;
shared inspection = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_inspection", Item = "inspection"]}[Data]
in
  #"Navigation 1";
shared inspection_order = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_inspection", Item = "inspection_order"]}[Data],
  #"Removed other columns" = Table.SelectColumns(#"Navigation 1", {"id", "tenant_id", "name_text", "description", "order_number", "order_control_number", "order_notes", "inspection_order_type_id", "inspection_template_id", "manufacturer_id", "manufacturer_display_name", "customer_id", "customer_display_name", "currency_iso_code", "date_completed", "date_canceled", "request_id", "date_created", "created_by_name", "date_last_updated", "lastupdated_by_name", "inspector_id", "price_book_id", "state", "manufacturer_customer_code", "customer_code", "date_of_first_inspection", "auto_renew_inspections"}),
  #"Replaced value" = Table.ReplaceValue(#"Removed other columns", "SDD", "SDG", Replacer.ReplaceText, {"currency_iso_code"})
in
  #"Replaced value";
shared inspection_order_type = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_inspection", Item = "inspection_order_type"]}[Data]
in
  #"Navigation 1";
shared inspection_template = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_inspection", Item = "inspection_template"]}[Data]
in
  #"Navigation 1";
shared inspection_type = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_inspection", Item = "inspection_type"]}[Data]
in
  #"Navigation 1";
shared region_inspection_role = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_inspection", Item = "region_inspection_role"]}[Data]
in
  #"Navigation 1";
shared region_inspection_role_type = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_inspection", Item = "region_inspection_role_type"]}[Data]
in
  #"Navigation 1";
shared inspection_order_region = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  Navigation = Source{[Schema = "trutesta_inspection", Item = "inspection_order_region"]}[Data],
  #"Removed other columns" = Table.SelectColumns(Navigation, {"id", "name_text"})
in
  #"Removed other columns";
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-qa", "gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-sandbox-prod"}, DefaultValue = "gbs-trutesta-qa"];
shared inspections_DF_Lastupdate = let
  Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}})
in
  #"Renamed columns";
shared Version = "1.0.3" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared Inspections_DF_Version = let
  Source = Version,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
  #"Replace errors";
shared Inspections_DF_DBName = let
  Source = DBName,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
  #"Replace errors";
