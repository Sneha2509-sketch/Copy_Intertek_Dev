[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = false, Type = type text, List = {"gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-sandbox-prod"}, DefaultValue = "gbs-trutesta-sandbox"];
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "SampleAudit_DailySnapshot_DataDestination", IsNewTarget = true], Settings = [Kind = "Manual", AllowCreation = true, ColumnSettings = [Mappings = {[SourceColumnName = "id", DestinationColumnName = "id"], [SourceColumnName = "date", DestinationColumnName = "date"], [SourceColumnName = "Status", DestinationColumnName = "Status"]}], DynamicSchema = false, UpdateMethod = [Kind = "Append"], TypeSettings = [Kind = "Table"]]]}]
shared SampleAudit_DailySnapshot = let
  Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT id,  now()- interval '5 hour' as Date,#(lf)CASE #(lf)WHEN status_code = 'sample.piece.status.received' THEN 'Received'#(lf)WHEN status_code='sample.piece.status.assembled' THEN 'Assembled'#(lf)WHEN status_code='sample.piece.status.request.disposal' THEN 'Request Disposal'#(lf)ELSE 'Transferred'#(lf)END AS ""Status""#(lf)FROM trutesta_sampletracker.sample_piece  #(lf)where status_code in ('sample.piece.status.received', 'sample.piece.status.assembled', 'sample.piece.status.request.disposal', 'sample.piece.status.transferred')#(lf)", CreateNavigationProperties = false]),
  #"Changed column type" = Table.TransformColumnTypes(Source, {{"date", type date}})
in
  #"Changed column type";
shared SampleAudit_DailySnapshot_DataDestination = let
  Pattern = Fabric.Warehouse([CreateNavigationProperties = false, HierarchicalNavigation = null]),
  Navigation_1 = Pattern{[workspaceId = "efe91f83-8d82-4266-8ba1-03c74db98134"]}[Data],
  Navigation_2 = Navigation_1{[warehouseId = "d696156f-8181-48ab-acaf-28dd7f06b9b8"]}[Data],
  TableNavigation = Navigation_2{[Item = "SampleAudit_Snapshot", Schema = "dbo"]}?[Data]?
in
  TableNavigation;
