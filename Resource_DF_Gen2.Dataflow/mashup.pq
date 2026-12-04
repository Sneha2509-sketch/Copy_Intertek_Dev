section Section1;
shared organization_budget_goal = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_delivery_organizations", Item = "organization_budget_goal"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
  #"Removed columns" = Table.RemoveColumns(#"Remove columns", {"date_created", "created_by_name", "date_last_updated", "lastupdated_by_name"})
in
    #"Removed columns";
shared resource_type = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_resource", Item = "resource_type"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
  #"Removed columns" = Table.RemoveColumns(#"Remove columns", {"date_created", "created_by_name", "date_last_updated", "lastupdated_by_name"})
in
    #"Removed columns";
shared ResourceDFLastUpdated = let
    Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}})
in
    #"Renamed columns";
shared resource = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  Navigation = Source{[Schema = "trutesta_resource", Item = "resource"]}[Data],
  #"Duplicated column" = Table.DuplicateColumn(Navigation, "resource_name", "email"),
  #"Reordered columns" = Table.ReorderColumns(#"Duplicated column", {"id", "tenant_id", "resource_name", "description", "document_entity_id", "document_entity_type_id", "resource_type_id", "date_created", "created_by_name", "date_last_updated", "lastupdated_by_name", "currency_iso_code", "working_time_zone", "resource_display_name", "billable_percent", "email", "status", "can_overallocate", "minimum_allocation_hours", "requires_dependent_resource", "organization_id", "tenant_user_id", "company_holiday_id", "requires_timesheet", "restrict_timesheet_to_working_days", "enable_time_sheet_tracking", "enable_project_updates", "about_path"}),
  RemovedOtherColumns = Table.SelectColumns(#"Reordered columns", {"id", "tenant_id", "resource_name", "resource_type_id", "currency_iso_code", "working_time_zone", "resource_display_name", "billable_percent", "email", "status", "organization_id", "tenant_user_id"}),
  #"Replaced value" = Table.ReplaceValue(RemovedOtherColumns, "jacob.rodriquez@intertek.com", "jacob.rodriguez@intertek.com", Replacer.ReplaceText, {"resource_name"}),
  #"Replaced value 1" = Table.ReplaceValue(#"Replaced value", "dgelbmann@aol.com", "dennis.gelbmann@intertek.com", Replacer.ReplaceText, {"resource_name"}),
  #"Extracted text before delimiter" = Table.TransformColumns(#"Replaced value 1", {{"resource_name", each Text.BeforeDelimiter(_, "@", 0), type text}}),
  #"Cleaned text" = Table.TransformColumns(#"Extracted text before delimiter", {{"resource_name", each Text.Clean(_), type text}}),
  #"Capitalized each word" = Table.TransformColumns(#"Cleaned text", {{"resource_name", each Text.Proper(_), type text}}),
  #"Replaced value 2" = Table.ReplaceValue(#"Capitalized each word", ".", " ", Replacer.ReplaceText, {"resource_name"})
in
    #"Replaced value 2";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "site_DataDestination", IsNewTarget = true], Settings = [Kind = "Manual", AllowCreation = true, ColumnSettings = [Mappings = {[SourceColumnName = "id", DestinationColumnName = "id"], [SourceColumnName = "tenant_id", DestinationColumnName = "tenant_id"], [SourceColumnName = "site_name", DestinationColumnName = "site_name"], [SourceColumnName = "nice_name", DestinationColumnName = "nice_name"]}], DynamicSchema = true, UpdateMethod = [Kind = "Replace"], TypeSettings = [Kind = "Table"]]]}]
shared site = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), Query = "SELECT site.id, #(lf)site.tenant_id, #(lf)site.name_text AS site_name, #(lf)regexp_replace(regexp_replace(site.name_text, 'Unites', 'United'), '^Intertek (United States|United Kingdom|Sri Lanka|United Arab Emirates|[A-Za-z0-9_]*) (.*)', '\2 (Intertek \1)') as nice_name #(lf)FROM trutesta_delivery_organizations.site #(lf)where site.id in (select distinct organization.site_id from trutesta_delivery_organizations.organization)", CreateNavigationProperties = false])
in
  Source;
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "organization_DataDestination", IsNewTarget = true], Settings = [Kind = "Manual", AllowCreation = true, ColumnSettings = [Mappings = {[SourceColumnName = "id", DestinationColumnName = "id"], [SourceColumnName = "organization_name", DestinationColumnName = "organization_name"], [SourceColumnName = "site_id", DestinationColumnName = "site_id"], [SourceColumnName = "status", DestinationColumnName = "status"], [SourceColumnName = "nice_name", DestinationColumnName = "nice_name"]}], DynamicSchema = true, UpdateMethod = [Kind = "Replace"], TypeSettings = [Kind = "Table"]]]}]
shared organization = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), Query = "SELECT distinct organization.id, #(lf)organization.name_text AS organization_name, #(lf)organization.site_id, organization.status, #(lf)regexp_replace(organization.name_text, 'Intertek (United States|United Kingdom|Sri Lanka|United Arab Emirates|[A-Za-z0-9_]*) (.*)', '\2 (Intertek \1)') as nice_name #(lf)FROM trutesta_delivery_organizations.organization#(lf)inner join trutesta_resource.resource on organization.id = resource.organization_id", CreateNavigationProperties = false])
in
  Source;
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-qa", "gbs-trutesta-sandbox-prod"}, DefaultValue = "gbs-trutesta-qa"];
shared Version = "1.0.7" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "Resource_DF_Version_DataDestination", IsNewTarget = true], Settings = [Kind = "Manual", AllowCreation = true, ColumnSettings = [Mappings = {[SourceColumnName = "Version", DestinationColumnName = "Version"]}], DynamicSchema = true, UpdateMethod = [Kind = "Replace"], TypeSettings = [Kind = "Table"]]]}]
shared Resource_DF_Version = let
  Source = Version,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
  #"Replace errors";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "Resource_DF_DBName_DataDestination", IsNewTarget = true], Settings = [Kind = "Manual", AllowCreation = true, ColumnSettings = [Mappings = {[SourceColumnName = "DBName", DestinationColumnName = "DBName"]}], DynamicSchema = true, UpdateMethod = [Kind = "Replace"], TypeSettings = [Kind = "Table"]]]}]
shared Resource_DF_DBName = let
  Source = DBName,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
  #"Replace errors";
shared resource_tag = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_resource", Item = "resource_tag"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
  #"Remove columns";
shared resource_skill_level = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_resource", Item = "resource_skill_level"]}[Data]
in
  #"Navigation 1";
shared resource_test_clause_qualification = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_resource", Item = "resource_test_clause_qualification"]}[Data]
in
  #"Navigation 1";
shared skill_level = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_resource", Item = "skill_level"]}[Data]
in
  #"Navigation 1";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "Updated_Resource_DF_DataDestination", IsNewTarget = true], Settings = [Kind = "Manual", AllowCreation = true, ColumnSettings = [Mappings = {[SourceColumnName = "Updated Time in UTC", DestinationColumnName = "Updated Time in UTC"]}], DynamicSchema = true, UpdateMethod = [Kind = "Replace"], TypeSettings = [Kind = "Table"]]]}]
shared Updated_Resource_DF = let
    Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}}),
  #"Changed column type" = Table.TransformColumnTypes(#"Renamed columns", {{"Updated Time in UTC", type datetime}})
in
    #"Changed column type";
shared site_DataDestination = let
  Pattern = Lakehouse.Contents([HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true, CreateNavigationProperties = false, EnableFolding = false]),
  Navigation_1 = Pattern{[workspaceId = "efe91f83-8d82-4266-8ba1-03c74db98134"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "5ddad544-6f4f-4b1e-be89-e097611b472e"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "site", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared organization_DataDestination = let
  Pattern = Lakehouse.Contents([HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true, CreateNavigationProperties = false, EnableFolding = false]),
  Navigation_1 = Pattern{[workspaceId = "efe91f83-8d82-4266-8ba1-03c74db98134"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "5ddad544-6f4f-4b1e-be89-e097611b472e"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "organization", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared Resource_DF_Version_DataDestination = let
  Pattern = Lakehouse.Contents([HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true, CreateNavigationProperties = false, EnableFolding = false]),
  Navigation_1 = Pattern{[workspaceId = "efe91f83-8d82-4266-8ba1-03c74db98134"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "5ddad544-6f4f-4b1e-be89-e097611b472e"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "Resource_DF_Version", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared Resource_DF_DBName_DataDestination = let
  Pattern = Lakehouse.Contents([HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true, CreateNavigationProperties = false, EnableFolding = false]),
  Navigation_1 = Pattern{[workspaceId = "efe91f83-8d82-4266-8ba1-03c74db98134"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "5ddad544-6f4f-4b1e-be89-e097611b472e"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "Resource_DF_DBName", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared Updated_Resource_DF_DataDestination = let
  Pattern = Lakehouse.Contents([HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true, CreateNavigationProperties = false, EnableFolding = false]),
  Navigation_1 = Pattern{[workspaceId = "efe91f83-8d82-4266-8ba1-03c74db98134"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "5ddad544-6f4f-4b1e-be89-e097611b472e"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "Updated_Resource_DF", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
