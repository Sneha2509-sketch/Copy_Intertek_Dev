section Section1;
shared LabReviewStatuses = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("lZJNDoIwEIWv0rA2vYNB90QTXRAWpR3NKBbSFgi3N3EoP5KC7l4735vMmzZNIyfskxtoEFpunXC15aKqTNmAinYR23ud7VZZXoFWqO9cgnF4QykclnragSVEsHhGBPpKoSUUNEPsdYBVIAvUxB68DrCVqC2RCakQR8N+wF6ukxyMKY2dGNiRbgI+Aw+QjmY5eR1gbZ2/0PXweThs0dMUg2srz8LNG1GgGt5z0YhdxvrQ8+81+nXk3fcP8stheffb3xkTtALdIsEY4ErlWYDsDQ==", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [status_code = _t, Status = _t])
in
  Source;
shared ScheduleStates = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("fZBBDoMgEEWv0rg2XqLddGdMuzIuKPxWEkTCqElvX0AxJp12NQ/mzR9C2xYke6jZoKJJTKiksBIGqiiLc8au/NbGwRkEcLBK21elYPQCLx4GFGe3/qle+6fLsf8nUB2Gf2y2T+2HTczMiNo6P0pQfM51Z0Z0YqYUV6/AKB5CvYPRpMoKBL+klCYjo02woYaPCN5tZ070gvoopcoIs80Xcef9cOq6Dw==", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [State_Code = _t, Name = _t])
in
  Source;
shared CertificateReviewStates = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("jY+xDsIwDER/BWWu8g+IBbaKtcoQ3AOMihslpvw+SdWILTD5nXRPJw+DIUTlK5NX2IiF8bZJS/AhxHnBaDqzr+i6PwR7n6diHctpGizZIKSU2yfZ9VtoOgEystyy0W/UrEc8QLp+ca7YFMgLYVqFQ8UfC+l1ebLWkW9y7gM=", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [code = _t, #"Review State" = _t])
in
  Source;
shared CertificateReviewEventNames = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("hZDBbsMwCIZfBflc5R2qnXrbetmhysFzaMOU2BmQRnv74cRJ1E1aD5bA/Hz8cLm4gKx0peAVK8Y74VSJ5sQPA6c7Nu7gjnv4sskpRSgaAW0RSrerD/9QKVpHQBFjnSK8bsk7kypGQB9aUOoRPISHYQsHGYax68TKywdcOfWWfY04YgWn2Mxjsyevq6b1AmaAFZsnBhk/Mei863kPjytoMtAqgY/vR4tP0TL2hbxGG3h2m+m2aZu6BkggpglK0290nlbggdEvLt/yCf7YLXXw0Z4I3aIlmvYDLpdzdf0D", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [event_name = _t, display_name = _t, comment = _t])
in
  Source;
shared TaskCommentEventNames = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("vVbbbtswDP0VIk8tUOQf1q7FCgxokRXrQ9EH2qZtrraUSUq8/P0oyRfZcdCn7aVNKd7O4SHTt7eNoSNT92W/N/pIxeZm88AKG4gG+XD1HbNrMb/WpMDVBDEA2EIZPEujW8jJOC45R8dabTfvN8vEt6e71GWlzuz9+lOHtSLPpApW1bLS8AxXvQOc1RrRNZgBRn8LKGD5SN0WXmrB2+IJlHaQUXCN8HHoj0tg52lxpz2BLi9zcocqpyaQvYtkJpZ7zGtw3FKoPlCd9w5beJUHQ1Bpj8NpyGtUVWyo0cHCKm8ORYxHqxWU2kjPzpH8EtNHoTvlG+zqE5CqWBEZG7LGMj5zLG1nbUusm3U9Gl4NS3oFtN589IPsBKjGij2phRaiPastoR8BuoXKJLg4BQyTXZBcWRr+ejJc+Vn8OGQtu+uk5a+UC5qkZwkcbNCj2NHvA1nndTJlFyKgiI4BSnAJTQzA+vbpSMpBjTb075njBMXeUEnGSLEx8wBkoCHEssgyDxzJ0wk6bprAia8nY/Ef8YjcYJM15Gdc6JCk0+YjHRGZnYzccrXA/Kl1SvEgZaj4iQ0Xw/5EXn13Hbsa7o3Rxnq+FHC718bPzhnOpVd9UANWK5rzfNh5NIVo0XHNohVPmp3zIT8K6zGW/Ce8sLXCvmQT6sjvmB+O7KD1zDs9k0VKxjfdJGJ9bjCXHp4U9Pb1RdtHN9maWtz+8br5YsmyjVUTEHJ9h/N176UmjYtp0G5ytv/rBZtv3ETyqBQxvYQCRtbmjORRElt4LGcvhn5R7rWSjHnUT3toHO/9AkjC2Wla0fea5tcVv+trzlej7yNa5OkxKB3VIPZzaWBRjFiG+MXXXtRL3PUwgYJLORAkV9dLpiOZIU63gqeJRmJ8paMsD85Hsyr/Cy0ElD04Ocjnbwui4HbplJawh3bObzDE/wnm+xduYoejyMPdyzxgE4PS3lMdJakn4yXZoJyfSTBYIasbKT0e6oqchS5+W0nB978=", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [event_name = _t, display_name = _t, Comment = _t])
in
  Source;
shared #"Deliverables State" = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("bc3BDsIwCAbgV1l6XvYSevCmMTEelh6wUEdCWtPV7fUtxnrixA98hHl2SMIbFXgITWuFSlOOkQODuNEN5579aNGd64IF9qT2/m9s3HaxKjx+g41elJDTs7HLL9nunZBKoY1Xzvr9pv1w7QP7aMmCzZ602CJACiSk6tCj9x8=", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Code = _t, #" State" = _t]),
  #"Renamed columns" = Table.RenameColumns(Source, {{" State", "State"}})
in
  #"Renamed columns";
shared InspectionStates = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("bY7LCsMgEEV/JbgO/kMIFLIpJdvgQnQaBtLRxmlK/77Gal+4O3fu4TLTJJCCB8PoSAbWDFKHgDOBFa3oCqq2IhpNBpYk9gXrorv4Bfhlvrmq4llLD2SR5igPh6455VTXaXNo0vBQsCp+Nr/3jo6bEa43XNPET9z7fgWd3860X0fQ9tGwi+6GcI/t/0WpJw==", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Code = _t, State = _t])
in
  Source;
shared SampleTrackerStates = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("i45WKk7MLchJ1SsuSSwpLdYrSM1LycxLV9JRCoCyYnXQ1RSlJqdmlqWmABUFwZiYqlIyiwvyi8GqXGBMTFVQ+xQgqhNzEBYruMCEYmMB", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Code = _t, State = _t])
in
  Source;
shared Equipment_States = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("dY5BCoMwEEWvIrMO6RmE7istXYmLqY52IB1tMub8jY3gounu8XkPftsCvVdeXiRqg6KSXUgGlgkMNJmquleOqDwLdOY3mMfRsVAKLplOd8GI7PDhqFj4bfAUbCAfud/S6z5Vt30qd5qc4atnKlks6jE8k3UmR/rHOh4aqI+33Qc=", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Code = _t, Status = _t])
in
  Source;
shared Version = "1.0.7" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared Static_States_DF_Version = let
  Source = Version,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
  #"Replace errors";
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-qa", "gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-sandbox-prod"}, DefaultValue = "gbs-trutesta-qa"];
shared StaticStatesDFLastUpdated = let
    Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}})
in
    #"Renamed columns";
shared Workflow_UUID = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("nZBPSwMxEMW/yrInhQ7kfzLHBRfxIKgtXkoPmWQii3W3bFPw45t61ksPAzOPx+8xb7/vt/wVdytzv+l366XyucbudWgXF0ZZgoaQgwKjnINAUYLQyZtMGKQ2/WHzN2Eb50zLd5NMFEWbEoFi1mBYBsCIDElkzBZJaZX/xbysS76kOi1zU6MsHpXwIK1FMFgEEInG1Mp5raW0yf+SnubKa+XPK2kcnrvxyKmuU4rHbjidjm25Es/dG5+WtU7zR3f3ML7fN3sQSapgGNoEMIQOorMMSB7bx7mwF7dGbHfD43gNSZawtApBKMrQqkFApxK4oIQMnCSTui2kGYlJG2sMsEsEJjICoWjwkrLTOXnpZH84/AA=", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Environment = _t, #"Workspace" = _t, UUID = _t])
in
  Source;
shared Dataflow_UUID = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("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", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Environment = _t, #"Workspace" = _t, Dataflow = _t, UUID = _t])
in
  Source;
shared Audit_States = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("i45WSixNySzRKy5JLCkt1itIzUvJzEtX0lEKgLJiYwE=", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [audit_status_code = _t, Status = _t])
in
  Source;
shared getWorkspace = (Source, workspace, environment) as text => 
let
    _workspace = Text.Trim(workspace),
    _environment = Text.Trim(environment),
    Filtered_Rows = Table.SelectRows(Source, each ( ([Environment]=environment) and ([Workspace] = workspace))),
    SingleRow = if Table.RowCount(Filtered_Rows) = 1 then Filtered_Rows else null
in
    SingleRow{0}[UUID];
shared getFunction = let
  Source = getWorkspace,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
  #"Replace errors";
shared EventsToInclude = let
  Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("dZDBCsIwEET/pWd/QqOeBKWCl9LDNhnDStyWbYz494oiNCW9vpmdWaZpKkViPNfDoH2Cq9rVHG1eBhr5ypYi91JwnCCOxS/ZDIlFyLKNgmJGtrCBJUPQGjSO7HO8J/6EXSiwmzcdqPv/tEuQOJGOyp6FwvnR3XkqFDtq3GBjES3P8Yv+XrVv", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Event_Name = _t])
in
  Source;
