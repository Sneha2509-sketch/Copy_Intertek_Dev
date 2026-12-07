section Section1;
shared publisher = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_standards", Item = "publisher"]}[Data]
in
  #"Navigation 1";
shared standard = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_standards", Item = "standard"]}[Data]
in
  #"Navigation 1";
shared standard_category = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_standards", Item = "standard_category"]}[Data]
in
  #"Navigation 1";
shared standard_delivery_organization = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_standards", Item = "standard_delivery_organization"]}[Data]
in
  #"Navigation 1";
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-qa", "gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-sandbox-prod"}, DefaultValue = "gbs-trutesta-qa"];
shared StandardsDFLastUpdate = let
    Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}})
in
    #"Renamed columns";
shared Version = "1.0.3" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared Standards_DF_Version = let
  Source = Version,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
  #"Replace errors";
shared Standards_DF_DBName = let
  Source = DBName,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
  #"Replace errors";
shared resource_activity = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_standards", Item = "resource_activity"]}[Data],
  #"Removed other columns" = Table.SelectColumns(#"Navigation 1", {"id", "qualified_resource_id", "qualified_resource_name", "reference_number", "sub_order_reference_number", "customer_display_name", "review_result_id", "review_result_name", "grade", "reviewer_resource_id", "reviewer_resource_name", "order_id", "sub_order_id", "customer_id", "comments", "date_review_completed", "total_iterations", "date_created", "skill_level", "client_deliverable_id", "task_review_id", "deliverable_type_id", "deliverable_type_name", "role_name", "customer_code", "deliverable_name"}),
  #"Changed column type" = Table.TransformColumnTypes(#"Removed other columns", {{"date_review_completed", type date}, {"date_created", type date}})
in
  #"Changed column type";
shared resource_review_standard = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_standards", Item = "resource_review_standard"]}[Data],
  #"Removed other columns" = Table.SelectColumns(#"Navigation 1", {"id", "resource_activity_id", "standard_id", "standard_name", "standard_description", "standard_origin", "date_created", "standard_number", "standard_prefix"}),
  #"Changed column type" = Table.TransformColumnTypes(#"Removed other columns", {{"date_created", type date}})
in
  #"Changed column type";
shared test_clause = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_standards", Item = "test_clause"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
  #"Remove columns";
shared standard_clause_category = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_standards", Item = "standard_clause_category"]}[Data]
in
  #"Navigation 1";
shared test_plan_node = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_testplans", Item = "test_plan_node"]}[Data],
  #"Filtered rows" = Table.SelectRows(#"Navigation 1", each ([entity_type] = "test-clauses")),
  #"Removed other columns" = Table.SelectColumns(#"Filtered rows", {"id", "test_plan_id", "name_text", "node_description", "status_code", "date_completed", "amount_revenue", "billing_milestone", "date_created", "entity_id", "organization_id", "test_status_code", "date_scheduled_start", "date_scheduled_end", "completed_by_resource_id", "last_message", "test_plan_node_key"})
in
  #"Removed other columns";
shared customer_product = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_custmodel", Item = "customer_product"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
  #"Remove columns";
shared product_type = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_custmodel", Item = "product_type"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
  #"Remove columns";
shared test_plan = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_testplans", Item = "test_plan"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
  #"Remove columns";
