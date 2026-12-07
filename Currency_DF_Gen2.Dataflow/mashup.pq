section Section1;
shared Currency = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 2, 0), Query = "SELECT currency.currency_iso_code,currency.description,currency.status,currency_format.format_expr, currency_exchange_rate.exchange_rate  FROM trutesta_currency.currency#(lf)inner join trutesta_currency.currency_format on currency.currency_format_id = currency_format.id#(lf)inner join trutesta_currency.currency_exchange_rate on currency_exchange_rate.currency_id = currency.id#(lf)inner join trutesta_currency.exchange_rate_period on currency_exchange_rate.exchange_rate_period_id = exchange_rate_period.id#(lf)where exchange_rate_period.current_period = 1", CreateNavigationProperties = false])
in
  Source;
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-qa", "gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-sandbox-prod", ""}, DefaultValue = "gbs-trutesta-sandbox-prod"];
shared Version = "1.0.2" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared Currency_DF_Version = let
  Source = Version,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
  #"Replace errors";
shared Currency_DF_DBName = let
  Source = DBName,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
  #"Replace errors";
shared CurrencyDFLastUpdated = let
    Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}})
in
    #"Renamed columns";
