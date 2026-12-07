section Section1;
shared audit = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_audits", Item = "audit"]}[Data],
  RemoveColumns = Table.SelectColumns(#"Navigation 1", {"id",  "name_text", "description", "audit_type_id", "is_internal_audit", "audit_entity_type_id", "date_audit_scheduled", "date_audit_completed", "impacts_accreditiation", "date_audit_canceled", "date_created", "date_audit_scheduled_end"})
in
  RemoveColumns;
shared finding = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_audits", Item = "finding"]}[Data],
  RemoveColumns = Table.SelectColumns(#"Navigation 1", {"id", "audit_id", "finding_severity_id", "name_text", "description", "status", "date_completed", "date_canceled", "date_created"})
in
  RemoveColumns;
shared finding_severity = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_audits", Item = "finding_severity"]}[Data],
  RemoveColumns = Table.SelectColumns(#"Navigation 1", {"id", "name_text", "description", "status", "date_created"})
in
  RemoveColumns;
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-qa", "gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-sandbox-prod", ""}, DefaultValue = "gbs-trutesta-sandbox-prod"];
shared audit_type = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_audits", Item = "audit_type"]}[Data],
  RemoveColumns = Table.SelectColumns(#"Navigation 1", {"id", "name_text", "description", "status", "date_created"})
in
  RemoveColumns;
shared #"DF Version" = "1.0.3" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared Audit_DF_Version = let
  Source = #"DF Version",
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DF Version"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DF Version", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DF Version", null}})
in
  #"Replace errors";
shared Audit_DBName = let
  Source = DBName,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
  #"Replace errors";
shared Audit_DF_LastUpdated = let
    Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}})
in
    #"Renamed columns";
