section Section1;
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-qa", "gbs-trutesta-sandbox-prod", ""}, DefaultValue = "gbs-trutesta-qa"];
shared #"DF Version" = "1.1.4" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared certificate_review_DF_Version = let
    Source = #"DF Version",
    #"Converted to Table" = #table(1, {{Source}}),
    #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DF Version"}}),
    #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DF Version", type text}}),
    #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DF Version", null}})
in
    #"Replace errors";
shared certificate_review_DBName = let
    Source = DBName,
    #"Converted to Table" = #table(1, {{Source}}),
    #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
    #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
    #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
    #"Replace errors";
shared #"Certification Rejections" = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_certificate", Item = "certificate_review_audit"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
    #"Filtered rows" = Table.SelectRows(#"Remove columns", each [date_created] >= #datetime(2022, 1, 1, 0, 0, 0)),
    #"Sorted rows" = Table.Sort(#"Filtered rows", {{"date_created", Order.Ascending}}),
    #"Filtered rows 1" = Table.SelectRows(#"Sorted rows", each ([event_name] = "certificate.review.state.rejected")),
    #"Removed columns" = Table.RemoveColumns(#"Filtered rows 1", {"deliverable_reason_id", "revision_id", "lastupdated_by_name", "date_last_updated", "created_by_name", "date_created", "transition_to_status", "original_status", "comment", "category", "tenant_id"}),
    #"Grouped rows" = Table.Group(#"Removed columns", {"certificate_review_id"}, {{"Total Certification Rejections", each Table.RowCount(_), Int64.Type}})
in
    #"Grouped rows";
shared #"Certificate Reviews with Rejections" = let
    Source = certificate_review,
    #"Sorted rows" = Table.Sort(Source, {{"date_created", Order.Ascending}}),
    #"Added index" = Table.AddIndexColumn(#"Sorted rows", "Index", 1, 1, Int64.Type),
    #"Reordered columns" = Table.ReorderColumns(#"Added index", {"Index", "task_review_id", "id", "queue_id", "cert_reviewer_id", "review_state", "date_created", "date_last_updated", "name_text", "receive_customer_display_name", "receive_customer_code", "deliverable_type_display_name", "is_revision", "date_approved", "date_rejected", "date_in_process", "total_rejections", "schedule_id", "report_type", "is_type_certification", "engineer_id", "lab_reviewer_id", "report_comment", "date_task_last_updated"}),
    #"Remove columns" = Table.RemoveColumns(#"Reordered columns", Table.ColumnsOfType(#"Reordered columns", {type table, type record, type list, type nullable binary, type binary, type function})),
    #"Merged queries" = Table.NestedJoin(#"Remove columns", {"id"}, #"Rejected Reviews", {"certificate_review_id"}, "Rejected Reviews", JoinKind.LeftOuter),
    #"Expanded Rejected Reviews" = Table.ExpandTableColumn(#"Merged queries", "Rejected Reviews", {"Certifcate Review Rejections"}, {"Certifcate Review Rejections"}),
    #"Replaced value" = Table.ReplaceValue(#"Expanded Rejected Reviews", null, 0, Replacer.ReplaceValue, {"Certifcate Review Rejections"}),
    #"Renamed columns" = Table.RenameColumns(#"Replaced value", {{"Certifcate Review Rejections", "Certificate Review Rejections"}}),
    #"Changed column type" = Table.TransformColumnTypes(#"Renamed columns", {{"Certificate Review Rejections", Int64.Type}})
in
    #"Changed column type";
shared #"Rejected Reviews" = let
    Source = certificate_review_audit,
    #"Filtered rows" = Table.SelectRows(Source, each ([event_name] = "certificate.review.state.rejected")),
    #"Removed other columns" = Table.SelectColumns(#"Filtered rows", {"certificate_review_id", "event_name"}),
    #"Grouped rows" = Table.Group(#"Removed other columns", {"certificate_review_id"}, {{"Certifcate Review Rejections", each Table.RowCount(_), Int64.Type}})
in
    #"Grouped rows";
shared certificate_review = let
    Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT#(lf)    cr.id,#(lf)    cr.queue_id,#(lf)    cr.task_review_id,#(lf)    cr.responsible_user_id AS cert_reviewer_id,#(lf)    cr.review_state,#(lf)    cr.date_created,#(lf)    cr.date_last_updated,#(lf)    cr.name_text,#(lf)    cr.receive_customer_display_name,#(lf)    cr.receive_customer_code,#(lf)    cr.deliverable_type_display_name,#(lf)    cr.is_revision,#(lf)    cr.date_approved,#(lf)    cr.date_rejected,#(lf)    cr.date_in_process,#(lf)    cr.total_rejections,#(lf)    st.schedule_id,#(lf)    sd.name_value AS report_type,#(lf)    sd.is_type_certification,#(lf)    st.responsible_resource_id AS engineer_id,#(lf)    st.reviewer_resource_id AS lab_reviewer_id,#(lf)    cr.report_comment,#(lf)    sdi.id as sdi_id,#(lf)    CASE#(lf)        WHEN (sdi.date_last_updated >= sd.date_last_updated)#(lf)             AND (sdi.date_last_updated > st.date_last_updated)#(lf)             THEN sdi.date_last_updated#(lf)        WHEN (sdi.date_last_updated < sd.date_last_updated)#(lf)             AND (sd.date_last_updated > st.date_last_updated)#(lf)             THEN sd.date_last_updated#(lf)        WHEN sd.date_last_updated > st.date_last_updated#(lf)             THEN sd.date_last_updated#(lf)        ELSE st.date_last_updated#(lf)    END AS date_task_last_updated#(lf)FROM trutesta_certificate.certificate_review cr#(lf)JOIN trutesta_delivery.schedule_task st#(lf)    ON cr.task_review_id = st.id#(lf)    AND st.parent_task_id IS NOT NULL#(lf)JOIN trutesta_delivery.task_deliverable_instance tdi#(lf)    ON tdi.schedule_task_id = st.id#(lf)JOIN trutesta_delivery.service_deliverable_instance sdi#(lf)    ON tdi.service_deliverable_instance_id = sdi.id#(lf)JOIN trutesta_delivery.service_deliverable sd#(lf)    ON sdi.service_deliverable_id = sd.id#(lf)WHERE st.parent_task_id IS NOT NULL#(lf)", CreateNavigationProperties = false]),
    #"Changed column type" = Table.TransformColumnTypes(Source, {{"is_type_certification", type logical}, {"is_revision", type logical}}),
    #"Removed other columns" = Table.SelectColumns(#"Changed column type", {"task_review_id", "date_last_updated"}),
    #"Grouped rows" = Table.Group(#"Removed other columns", {"task_review_id"}, {{"MaxDateLastUpdated", each List.Max([date_last_updated]), type nullable datetime}}),
    #"Merged queries" = Table.NestedJoin(#"Grouped rows", {"MaxDateLastUpdated"}, #"Changed column type", {"date_last_updated"}, "certificate_review", JoinKind.LeftOuter),
    #"Expanded certificate_review 1" = Table.ExpandTableColumn(#"Merged queries", "certificate_review", {"id", "queue_id", "task_review_id", "cert_reviewer_id", "review_state", "date_created", "date_last_updated", "name_text", "receive_customer_display_name", "receive_customer_code", "deliverable_type_display_name", "is_revision", "date_approved", "date_rejected", "date_in_process", "total_rejections", "schedule_id", "report_type", "is_type_certification", "engineer_id", "lab_reviewer_id", "report_comment", "sdi_id", "date_task_last_updated"}, {"id", "queue_id", "task_review_id.1", "cert_reviewer_id", "review_state", "date_created", "date_last_updated", "name_text", "receive_customer_display_name", "receive_customer_code", "deliverable_type_display_name", "is_revision", "date_approved", "date_rejected", "date_in_process", "total_rejections", "schedule_id", "report_type", "is_type_certification", "engineer_id", "lab_reviewer_id", "report_comment", "sdi_id", "date_task_last_updated"}),
    #"Removed columns 1" = Table.RemoveColumns(#"Expanded certificate_review 1", {"task_review_id.1"}),
    #"Removed columns" = Table.RemoveColumns(#"Removed columns 1", {"MaxDateLastUpdated"}),
    #"Removed duplicates" = Table.Distinct(#"Removed columns", {"task_review_id"})
in
    #"Removed duplicates";
shared certificate_review_days_in_rejection = let
    Source = certificate_review_audit,
    RemovedOtherColumns = Table.SelectColumns(
    Source,
    {"certificate_review_id", "date_created", "event_name"}
    ),
    FilteredRows = Table.SelectRows(
    RemovedOtherColumns,
    each [event_name]
    = "certificate.review.state.rejected"
    or [event_name] = "certificate.review.state.resumed"
    ),
    SortedRows = Table.Sort(
    FilteredRows,
    {{"certificate_review_id", Order.Ascending}, {"date_created", Order.Ascending}}
    ),
    AddedIndex = Table.AddIndexColumn(SortedRows, "Index", 0, 1, Int64.Type),
    #"Changed column type" = Table.TransformColumnTypes(AddedIndex, {{"date_created", type date}}),
    BufferedTable = Table.Buffer(#"Changed column type"),
    AddNewColumn = Table.AddColumn(
    BufferedTable,
    "DateDiff",
    each try
    if [event_name]
    = "certificate.review.state.resumed"
    and [certificate_review_id] = BufferedTable{[Index] - 1}[certificate_review_id]
    and BufferedTable{[Index] - 1}[event_name] = "certificate.review.state.rejected"
    then
    NumberOfWorkingDays(BufferedTable{[Index] - 1}[date_created], [date_created])
    else
    null
    otherwise
    null
    ),
    #"Changed column type 1" = Table.TransformColumnTypes(AddNewColumn, {{"DateDiff", Int64.Type}}),
    #"Filtered rows" = Table.SelectRows(#"Changed column type 1", each [DateDiff] <> null and [DateDiff] <> ""),
    #"Removed columns" = Table.RemoveColumns(#"Filtered rows", {"date_created", "event_name", "Index"}),
    #"Grouped rows" = Table.Group(#"Removed columns", {"certificate_review_id"}, {{"Days Rejected", each List.Sum([DateDiff]), type nullable number}})
in
    #"Grouped rows";
shared NumberOfWorkingDays = (StartDate as date, EndDate as date) as number =>
    let
    // Check if StartDate and EndDate are the same
    IsSameDay = if StartDate = EndDate then 0 else null,
    // Generate a list of dates from StartDate to EndDate
    DateList = if IsSameDay = null then List.Dates(StartDate, Duration.Days(EndDate - StartDate) + 1, #duration(1, 0, 0, 0)) else {},
    // Convert the list of dates into a table
    DateTable = if IsSameDay = null then Table.FromList(DateList, Splitter.SplitByNothing(), {"Date"}) else #table({"Date"}, {}),
    // Add a column to determine the day of the week (0 = Sunday, 6 = Saturday)
    AddDayOfWeek = if IsSameDay = null then Table.AddColumn(DateTable, "DayOfWeek", each Date.DayOfWeek([Date], Day.Sunday), Int64.Type) else DateTable,
    // Filter out weekends (Saturday = 6, Sunday = 0)
    FilteredDates = if IsSameDay = null then Table.SelectRows(AddDayOfWeek, each [DayOfWeek] <> 0 and [DayOfWeek] <> 6) else DateTable,
    // Count the remaining weekdays
    WorkingDaysCount = if IsSameDay = null then Table.RowCount(FilteredDates) - 1 else 0
in
    WorkingDaysCount;
shared TurnAroundTime = let
    Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT #(lf)certificate_review_id, #(lf)CASE #(lf)WHEN event_name IN ('certification.review.created', 'certificate.review.state.resumed') THEN 'S'#(lf)ELSE 'E'#(lf)END AS start_end, date_created,#(lf)LAG(date_created) OVER (ORDER BY certificate_review_id, date_created) AS previous_date_created,#(lf)LAG(certificate_review_id) OVER (ORDER BY certificate_review_id, date_created) AS previous_certificate_review_id,#(lf)CASE #(lf)WHEN LAG(event_name) OVER (ORDER BY certificate_review_id, date_created) IN ('certification.review.created', 'certificate.review.state.resumed') THEN 'S'#(lf)ELSE 'E'#(lf)END AS previous_start_end#(lf)FROM trutesta_certificate.certificate_review_audit#(lf)where event_name in ('certificate.review.state.rejected', 'certificate.review.state.resumed', 'certificate.review.state.approved', 'certification.review.created')#(lf)AND certificate_review_audit.date_created > '2021-12-31'#(lf)ORDER BY certificate_review_id, date_created", CreateNavigationProperties = false]),
    #"Filtered rows" = Table.SelectRows(Source, each ([start_end] = "E") and ([previous_start_end] = "S") and ([certificate_review_id] = [previous_certificate_review_id])),
    #"Removed columns" = Table.RemoveColumns(#"Filtered rows", {"previous_start_end"})
in
    #"Removed columns";
shared WorkDays = (StartDate as date, EndDate as date) as number =>
    let
    DateList =  List.Dates(StartDate, Duration.Days(EndDate - StartDate) + 1, #duration(1, 0, 0, 0)),
    // Convert the list of dates into a table
    DateTable = Table.FromList(DateList, Splitter.SplitByNothing(), {"Date"}),
    // Add a column to determine the day of the week (0 = Sunday, 6 = Saturday)
    AddDayOfWeek = Table.AddColumn(DateTable, "DayOfWeek", each Date.DayOfWeek([Date], Day.Sunday), Int64.Type),
    // Filter out weekends (Saturday = 6, Sunday = 0)
    FilteredDates = Table.SelectRows(AddDayOfWeek, each [DayOfWeek] <> 0 and [DayOfWeek] <> 6),
    // Count the remaining weekdays
    WorkingDaysCount = Table.RowCount(FilteredDates)
in
    WorkingDaysCount;
shared #"Days In Rejection(SUM)" = let
    Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT certificate_review_id,#(lf)date_created,#(lf)event_name,#(lf)LAG(certificate_review_id) OVER (ORDER BY certificate_review_id, date_created) AS previous_certificate_review_id,#(lf)LAG(date_created) OVER (ORDER BY certificate_review_id, date_created) AS previous_date_created,#(lf)LAG(event_name) OVER (ORDER BY certificate_review_id, date_created) AS previous_event_name#(lf)FROM trutesta_certificate.certificate_review_audit#(lf)WHERE event_name in ('certificate.review.state.rejected', 'certificate.review.state.resumed') AND certificate_review_audit.date_created > '2023-12-31'#(lf)ORDER BY certificate_review_id, date_created", CreateNavigationProperties = false]),
    #"Filtered rows" = Table.SelectRows(Source, each [event_name] = "certificate.review.state.resumed" and [previous_event_name] = "certificate.review.state.rejected" and [certificate_review_id] = [previous_certificate_review_id]),
    #"Changed column type" = Table.TransformColumnTypes(#"Filtered rows", {{"date_created", type date}, {"previous_date_created", type date}}),
    #"Added custom" = Table.AddColumn(#"Changed column type", "DateDiff", each WorkDays([previous_date_created], [date_created])),
    #"Changed column type 1" = Table.TransformColumnTypes(#"Added custom", {{"DateDiff", Int64.Type}}),
    #"Removed other columns" = Table.SelectColumns(#"Changed column type 1", {"certificate_review_id", "DateDiff"}),
    #"Grouped rows" = Table.Group(#"Removed other columns", {"certificate_review_id"}, {{"Days Rejected", each List.Sum([DateDiff]), type nullable number}})
in
    #"Grouped rows";
shared #"Days In Rejection" = let
    Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT certificate_review_id,#(lf)date_created,#(lf)event_name,#(lf)LAG(certificate_review_id) OVER (ORDER BY certificate_review_id, date_created) AS previous_certificate_review_id,#(lf)LAG(date_created) OVER (ORDER BY certificate_review_id, date_created) AS previous_date_created,#(lf)LAG(event_name) OVER (ORDER BY certificate_review_id, date_created) AS previous_event_name#(lf)FROM trutesta_certificate.certificate_review_audit#(lf)WHERE event_name in ('certificate.review.state.rejected', 'certificate.review.state.resumed') AND certificate_review_audit.date_created > '2021-12-31'#(lf)ORDER BY certificate_review_id, date_created", CreateNavigationProperties = false]),
    #"Filtered rows" = Table.SelectRows(Source, each [event_name] = "certificate.review.state.resumed" and [previous_event_name] = "certificate.review.state.rejected" and [certificate_review_id] = [previous_certificate_review_id]),
    #"Changed column type" = Table.TransformColumnTypes(#"Filtered rows", {{"date_created", type date}, {"previous_date_created", type date}}),
    #"Added custom" = Table.AddColumn(#"Changed column type", "DateDiff", each WorkDays([previous_date_created], [date_created])),
    #"Changed column type 1" = Table.TransformColumnTypes(#"Added custom", {{"DateDiff", Int64.Type}}),
    #"Removed other columns" = Table.SelectColumns(#"Changed column type 1", {"certificate_review_id", "DateDiff"})
in
    #"Removed other columns";
shared #"Days In Rejection(Avg)" = let
    #"Grouped rows" = Table.Group(#"Days In Rejection", {"certificate_review_id"}, {{"Days Rejected", each List.Average([DateDiff]), type nullable number}})
in
    #"Grouped rows";
shared #"InProcess TAT" = let
    Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT #(lf)certificate_review_id, #(lf)CASE #(lf)WHEN event_name IN ('certification.review.state.inprocess', 'certificate.review.state.resumed') THEN 'S'#(lf)ELSE 'E'#(lf)END AS start_end, date_created,#(lf)LAG(date_created) OVER (ORDER BY certificate_review_id, date_created) AS previous_date_created,#(lf)LAG(certificate_review_id) OVER (ORDER BY certificate_review_id, date_created) AS previous_certificate_review_id,#(lf)CASE #(lf)WHEN LAG(event_name) OVER (ORDER BY certificate_review_id, date_created) IN ('certification.review.state.inprocess', 'certificate.review.state.resumed') THEN 'S'#(lf)ELSE 'E'#(lf)END AS previous_start_end#(lf)FROM trutesta_certificate.certificate_review_audit#(lf)where event_name in ('certificate.review.state.rejected', 'certificate.review.state.resumed', 'certificate.review.state.approved', 'certification.review.state.inprocess')#(lf)AND certificate_review_audit.date_created > '2021-12-31'#(lf)ORDER BY certificate_review_id, date_created", CreateNavigationProperties = false]),
    #"Filtered rows" = Table.SelectRows(Source, each ([start_end] = "E") and ([previous_start_end] = "S") and ([certificate_review_id] = [previous_certificate_review_id])),
    #"Removed columns" = Table.RemoveColumns(#"Filtered rows", {"previous_start_end"})
in
    #"Removed columns";
shared RangeStart = let RangeStart = #datetime(0001,01,01,00,00,00) meta [IsParameterQuery=true, List={}, Type="DateTime", IsParameterQueryRequired=true, Description="autogenerated_for_incremental_refresh"] in RangeStart;
shared RangeEnd = let RangeEnd = #datetime(9999,12,31,23,59,59) meta [IsParameterQuery=true, List={}, Type="DateTime", IsParameterQueryRequired=true, Description="autogenerated_for_incremental_refresh"] in RangeEnd;
shared certificate_review_audit = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_certificate", Item = "certificate_review_audit"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function})),
    #"Filtered rows" = Table.SelectRows(#"Remove columns", each [date_created] >= #datetime(2022, 1, 1, 0, 0, 0)),
    #"Filtered rows 1" = Table.SelectRows(#"Filtered rows", each ([category] = "audit.category.event")),
    #"Removed columns" = Table.RemoveColumns(#"Filtered rows 1", {"id", "tenant_id", "comment", "original_status", "transition_to_status", "created_by_name", "date_last_updated", "lastupdated_by_name", "revision_id", "sequence_number"})
in
    #"Removed columns";
shared service_deliverable_instance_standard = let
    Source = PostgreSQL.Database("localhost", DBName),
    #"Navigation 1" = Source{[Schema = "trutesta_delivery", Item = "service_deliverable_instance_standard"]}[Data],
    #"Remove columns" = Table.RemoveColumns(#"Navigation 1", Table.ColumnsOfType(#"Navigation 1", {type table, type record, type list, type nullable binary, type binary, type function}))
in
    #"Remove columns";
