section Section1;
shared tenant_user = let
    Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
    Navigation = Source{[Schema = "trutesta_tenant", Item = "tenant_user"]}[Data],
    #"Remove columns" = Table.RemoveColumns(Navigation, Table.ColumnsOfType(Navigation, {type table, type record, type list, type nullable binary, type binary, type function})),
    #"Removed columns" = Table.RemoveColumns(#"Remove columns", {"site_display_name"}),
    #"Capitalized each word" = Table.TransformColumns(#"Removed columns", {{"first_name", each Text.Proper(_), type text}}),
    #"Capitalized each word 1" = Table.TransformColumns(#"Capitalized each word", {{"last_name", each Text.Proper(_), type text}})
in
    #"Capitalized each word 1";
shared Version = "1.0.3" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-qa", "gbs-trutesta-sandbox-prod"}, DefaultValue = "gbs-trutesta-production"];
shared Tenant_DF_Version = let
    Source = Version,
    #"Converted to Table" = #table(1, {{Source}}),
    #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
    #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
    #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
    #"Replace errors";
shared Tenant_DF_DBName = let
    Source = DBName,
    #"Converted to Table" = #table(1, {{Source}}),
    #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
    #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
    #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
    #"Replace errors";
shared TenantDFLastUpdated = let
    Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}})
in
    #"Renamed columns";
shared tenant_user_log = let
  Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT tenant_user_id, cast(date_created as date), application_name#(lf)FROM trutesta_tenant.tenant_user_log#(lf)where event_name = 'tenant.user.logged.success'#(lf)group by tenant_user_id, cast(date_created as date), application_name", CreateNavigationProperties = false]),
  #"Added index" = Table.AddIndexColumn(Source, "Index", 0, 1, Int64.Type)
in
  #"Added index";
shared tenant_user_application = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_tenant", Item = "tenant_user_application"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
    #"Remove columns";
shared tenant_application = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_tenant", Item = "tenant_application"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
    #"Remove columns";
shared application = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_tenant", Item = "application"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
    #"Remove columns";
