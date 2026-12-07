section Section1;
shared cdr_section_2 = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_certification_metadata", Item = "cdr_section_2"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
  #"Removed columns" = Table.RemoveColumns(#"Remove columns", {"document_id", "bucket_storage_uuid", "file_name"})
in
  #"Removed columns";
shared cdr_section_4 = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_certification_metadata", Item = "cdr_section_4"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
  #"Remove columns";
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = false, Type = type text, List = {"gbs-trutesta-sandbox-prod", "gbs-trutesta-production"}, DefaultValue = "gbs-trutesta-sandbox-prod"];
shared DF_Version = "1.0.1" meta [IsParameterQuery = true, IsParameterQueryRequired = false, Type = type text];
shared CDR_DF_Version = let
  Source = #"DF_Version",
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DF Version"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DF Version", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DF Version", null}})
in
  #"Replace errors";
shared CDR_DBName = let
  Source = DBName,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
  #"Replace errors";
shared CDR_DF_LastUpdated = let
    Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}})
in
    #"Renamed columns";
shared fxCategorizeProduct = (productName as nullable text) as record =>
let
    Raw = if productName = null then "" else Text.Trim(productName),
    ProductText = Text.Upper(Raw),
    HasAny = (terms as list) as logical =>
        List.AnyTrue(List.Transform(terms, each Text.Contains(ProductText, _))),
    // Lighting should require lighting context, not just "LED"
    IsLightingContext =
        HasAny({
            "LIGHT", "LIGHTING", "LAMP", "LAMPS", "LUMINAIRE", "LUMINAIRES",
            "BULB", "BULBS", "FIXTURE", "FIXTURES", "CHANDELIER", "SCONCE",
            "CEILING FAN WITH LIGHT", "PENDANT", "DOWNLIGHT", "FLOODLIGHT",
            "FLOOD LIGHT", "STRING LIGHT", "LIGHT CHAIN", "NIGHT LIGHT",
            "GARAGE LIGHT", "LED STRIP", "GROW LIGHT", "VANITY LIGHT"
        }),
    // Consumer electronics context
    IsTV =
        HasAny({" TV", "TV ", "TV,", "TV/", " TV)", "(TV", "TELEVISION", "SMART TV", "ANDROID TV", "GOOGLE TV", "OLED TV", "QLED TV", "LCD TV", "LED TV", "DLED TV"}),
    IsDisplay =
        HasAny({"MONITOR", "DISPLAY UNIT", "LCD MONITOR", "OLED MONITOR", "GAMING MONITOR"}),
    IsAudio =
        HasAny({"SOUNDBAR", "SPEAKER", "SPEAKERS", "HEADPHONE", "HEADPHONES", "EARBUD", "EARBUDS", "EARPHONE", "EARPHONES", "HOME THEATER", "HOME THEATRE", "AMPLIFIER", "RECEIVER", "SUBWOOFER", "MICROPHONE"}),
    IsComputer =
        HasAny({"LAPTOP", "NOTEBOOK", "CHROMEBOOK", "DESKTOP", "ALL-IN-ONE PC", "ALL IN ONE PC", "PC ", "TABLET", "2-IN-1", "2 IN 1"}),
    IsPhone =
        HasAny({"SMARTPHONE", "CELL PHONE", "MOBILE PHONE", "PHONE", "HANDSET", "IPHONE"}),
    IsImaging =
        HasAny({"CAMERA", "WEBCAM", "CAMCORDER", "PROJECTOR", "DIGITAL PHOTO FRAME", "PHOTO FRAME"}),
    IsNetworking =
        HasAny({"ROUTER", "MODEM", "ACCESS POINT", "WIFI", "WI-FI", "MESH", "SWITCH", "HUB"}),
    IsGaming =
        HasAny({"GAME CONSOLE", "GAMING CONSOLE", "VIDEO GAME CONSOLE", "CONTROLLER", "JOYSTICK", "VR HEADSET", "AR HEADSET"}),
    // Exclusions for false positives
    IsMedicalContext =
        HasAny({"MRI", "CT", "TOMOGRAPHY", "RADIATION ONCOLOGY", "COIL", "PATIENT", "BLOOD PRESSURE", "CARDIAC", "HEMODYNAMIC", "INFUSION", "VENTILATOR", "ULTRASOUND", "XRAY", "X-RAY", "MONITORING SYSTEM", "FLOW MONITOR", "MEDICAL"}),
    IsCommercialDisplayCase =
        HasAny({"DISPLAY CASE", "DISPLAY CABINET", "DISPLAY FREEZER", "DISPLAY REFRIGERATOR", "DISPLAY REFRIGERATORS"}),
    Result =
        if ProductText = "" then
            [
                Category = "Unknown",
                SubCategory = "Unknown",
                Probability = 0.00,
                MappingNotes = "Blank product name"
            ]
        // Consumer Electronics - highest priority for ambiguous LED/LCD/OLED terms
        else if IsTV then
            [
                Category = "Consumer Electronics",
                SubCategory = "TVs",
                Probability = if HasAny({"SMART TV", "OLED TV", "QLED TV", "LED TV", "LCD TV", "DLED TV", "TELEVISION"}) then 0.99 else 0.95,
                MappingNotes = "Consumer electronics precedence rule: TV/television context matched before generic LED or lighting rules"
            ]
        else if IsDisplay and not IsMedicalContext and not IsCommercialDisplayCase then
            [
                Category = "Consumer Electronics",
                SubCategory = "Monitors & Displays",
                Probability = if HasAny({"GAMING MONITOR", "LCD MONITOR", "OLED MONITOR"}) then 0.97 else 0.90,
                MappingNotes = "Consumer electronics display rule matched; excluded medical monitoring and commercial display case contexts"
            ]
        else if IsAudio then
            [
                Category = "Consumer Electronics",
                SubCategory = "Audio Equipment",
                Probability = if HasAny({"SOUNDBAR", "HEADPHONE", "EARBUD", "HOME THEATER", "RECEIVER", "AMPLIFIER", "SUBWOOFER"}) then 0.97 else 0.90,
                MappingNotes = "Consumer electronics audio rule matched"
            ]
        else if IsComputer then
            [
                Category = "Consumer Electronics",
                SubCategory = "Computers & Tablets",
                Probability = if HasAny({"LAPTOP", "NOTEBOOK", "CHROMEBOOK", "TABLET"}) then 0.97 else 0.90,
                MappingNotes = "Consumer electronics computer rule matched"
            ]
        else if IsPhone then
            [
                Category = "Consumer Electronics",
                SubCategory = "Mobile Devices",
                Probability = if HasAny({"SMARTPHONE", "CELL PHONE", "MOBILE PHONE", "IPHONE"}) then 0.96 else 0.85,
                MappingNotes = "Consumer electronics phone rule matched"
            ]
        else if IsImaging then
            [
                Category = "Consumer Electronics",
                SubCategory = "Cameras & Projectors",
                Probability = if HasAny({"CAMERA", "WEBCAM", "CAMCORDER", "PROJECTOR"}) then 0.96 else 0.88,
                MappingNotes = "Consumer electronics imaging rule matched"
            ]
        else if IsNetworking then
            [
                Category = "Consumer Electronics",
                SubCategory = "Networking Devices",
                Probability = if HasAny({"ROUTER", "MODEM", "ACCESS POINT"}) then 0.95 else 0.88,
                MappingNotes = "Consumer electronics networking rule matched"
            ]
        else if IsGaming then
            [
                Category = "Consumer Electronics",
                SubCategory = "Gaming Devices & Accessories",
                Probability = 0.95,
                MappingNotes = "Consumer electronics gaming rule matched"
            ]
        // Lighting only when actual lighting context exists
        else if IsLightingContext and HasAny({"LED"}) then
            [
                Category = "Lighting",
                SubCategory = "LED Lighting",
                Probability = if HasAny({"LED LAMP", "LED BULB", "LED LIGHT", "LED LUMINAIRE", "LED STRIP", "LED PANEL"}) then 0.96 else 0.88,
                MappingNotes = "Lighting rule matched because LED appears with lighting context; prevents LED TVs from being misclassified"
            ]
        else if IsLightingContext then
            [
                Category = "Lighting",
                SubCategory = "Lighting Fixtures & Lamps",
                Probability = 0.90,
                MappingNotes = "Lighting context matched without relying on generic LED token"
            ]
        // Appliances
        else if HasAny({"RICE COOKER", "COOKER", "MICROWAVE", "TOASTER", "OVEN", "AIR FRYER", "BLENDER", "MIXER", "COFFEE MAKER", "VACUUM", "REFRIGERATOR", "FREEZER", "DISHWASHER", "WASHING MACHINE", "DRYER", "DEHUMIDIFIER", "HUMIDIFIER", "AIR CONDITIONER", "HEAT PUMP"}) then
            [
                Category = "Home Appliances",
                SubCategory =
                    if HasAny({"RICE COOKER", "COOKER", "MICROWAVE", "TOASTER", "OVEN", "AIR FRYER", "BLENDER", "MIXER", "COFFEE MAKER"}) then "Kitchen Appliances"
                    else if HasAny({"VACUUM"}) then "Cleaning Appliances"
                    else if HasAny({"REFRIGERATOR", "FREEZER", "DISHWASHER", "WASHING MACHINE", "DRYER"}) then "Major Appliances"
                    else "Climate Control Appliances",
                Probability = 0.92,
                MappingNotes = "Home appliance rule matched"
            ]
        else
            [
                Category = "Other",
                SubCategory = "Manual Review",
                Probability = 0.35,
                MappingNotes = "No strong category rule matched; manual review recommended"
            ]
in
    Result;
shared CDR_Products = let
    Source = cdr_section_2,
    #"Removed Other Columns" = Table.SelectColumns(Source,{"product"}),
    #"Lowercased Text" = Table.TransformColumns(#"Removed Other Columns",{{"product", Text.Lower, type text}}),
    #"Cleaned Text" = Table.TransformColumns(#"Lowercased Text",{{"product", Text.Clean, type text}}),
    #"Trimmed Text" = Table.TransformColumns(#"Cleaned Text",{{"product", Text.Trim, type text}}),
    #"Removed Duplicates" = Table.Distinct(#"Trimmed Text")
in
    #"Removed Duplicates";
shared CDR_ProductCategoryMap = let
    // Replace CDR_Products below with the name of your existing source query/table.
    Source = CDR_Products,

    // Keep the original product name and add a normalized key for easier matching.
    AddNormalizedProduct =
        Table.AddColumn(
            Source,
            "NormalizedProduct",
            each if [product] = null then null else Text.Lower(Text.Trim([product])),
            type text
        ),

    // Optional manual override table. Keep this as an empty table to start,
    // then add rows for products you want to force into a specific category.
    ManualOverrides =
        #table(
            type table [OriginalProductName = text, Category = text, SubCategory = text],
            {
                // Example:
                // {"smart tower fan", "HVAC & Refrigeration", "Fans & Ventilation"}
            }
        ),

    MergeOverrides =
        Table.NestedJoin(
            AddNormalizedProduct,
            {"product"},
            ManualOverrides,
            {"OriginalProductName"},
            "Override",
            JoinKind.LeftOuter
        ),

    ExpandOverrides =
        Table.ExpandTableColumn(
            MergeOverrides,
            "Override",
            {"Category", "SubCategory"},
            {"OverrideCategory", "OverrideSubCategory"}
        ),

    AddRuleClassification =
    Table.AddColumn(
        ExpandOverrides,
        "RuleResult",
        each fxCategorizeProduct([product]),
        type [Category = text, SubCategory = text, Probability = number, MappingNotes = text]
    ),


  ExpandRuleClassification =
    Table.ExpandRecordColumn(
        AddRuleClassification,
        "RuleResult",
        {"Category", "SubCategory", "Probability", "MappingNotes"},
        {"RuleCategory", "RuleSubCategory", "RuleProbability", "RuleMappingNotes"}
    ),


    FinalCategory =
        Table.AddColumn(
            ExpandRuleClassification,
            "Category",
            each if [OverrideCategory] <> null then [OverrideCategory] else [RuleCategory],
            type text
        ),

    FinalSubCategory =
        Table.AddColumn(
            FinalCategory,
            "SubCategory",
            each if [OverrideSubCategory] <> null then [OverrideSubCategory] else [RuleSubCategory],
            type text
        ),

    FinalColumns =
    Table.SelectColumns(
        FinalSubCategory,
        {"product", "Category", "SubCategory", "NormalizedProduct", "RuleProbability", "RuleMappingNotes"}
    )

in
    FinalColumns;
shared cdr_section_9 = let
  Source = PostgreSQL.Database("localhost", DBName),
  #"Navigation 1" = Source{[Schema = "trutesta_certification_metadata", Item = "cdr_section_9"]}[Data],
  #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
  #"Remove columns";
