section Section1;
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-qa", "gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-sandbox-prod", ""}, DefaultValue = "gbs-trutesta-qa"];
shared WorkingHoursLastUpdate = let
    Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}})
in
    #"Renamed columns";
shared Version = "1.0.2" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared Working_Hours_DF_Version = let
    Source = Version,
    #"Converted to Table" = #table(1, {{Source}}),
    #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
    #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
    #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
    #"Replace errors";
shared Working_Hours_DF_DBName = let
    Source = DBName,
    #"Converted to Table" = #table(1, {{Source}}),
    #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
    #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
    #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
    #"Replace errors";
shared deliverable_audit = let
    Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 5, 0), Query = "SELECT deliverable_audit.id, deliverable_audit.date_created, deliverable_audit.created_by_name, deliverable_audit.event_name, resource.working_time_zone #(lf)FROM trutesta_client_deliverable.deliverable_audit#(lf)INNER JOIN trutesta_resource.resource on resource.resource_name = deliverable_audit.created_by_name#(lf)WHERE deliverable_audit.event_name is not null", CreateNavigationProperties = false])
in
    Source;
