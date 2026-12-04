section Section1;
shared deliverable = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 5, 0), Query = "SELECT#(lf)    deliverable.id,#(lf)    deliverable.name_text,#(lf)    deliverable.description,#(lf)    deliverable.deliverable_type_id,#(lf)    deliverable.transacting_customer_display_name,#(lf)    deliverable.receive_customer_id,#(lf)    deliverable.receive_customer_display_name,#(lf)    deliverable.deliverable_state,#(lf)    deliverable.date_issued,#(lf)    deliverable.date_revised,#(lf)    deliverable.date_created,#(lf)    deliverable.date_last_updated,#(lf)    deliverable.products_covered,#(lf)    deliverable.is_legacy,#(lf)    deliverable.formatted_standards,#(lf)    deliverable.project_number,#(lf)    deliverable.date_withdrawn,#(lf)    deliverable.date_under_revision,#(lf)    deliverable.revision_project_number,#(lf)    deliverable.models,#(lf)    deliverable.engineering_resource_name,#(lf)    deliverable.reviewer_resource_name,#(lf)    deliverable.receiving_customer_code,#(lf)    deliverable.search_name,#(lf)    deliverable.issuing_organization_name,#(lf)    deliverable.responsible_organization_name,#(lf)    deliverable.reviewer_organization_name,#(lf)    deliverable.date_made_official,#(lf)    deliverable.date_expires,#(lf)    deliverable.local_date_issued,#(lf)    deliverable.local_date_revised,#(lf)    deliverable.date_hold,#(lf)    customer.country_iso_code AS country_iso_code,#(lf)    CASE#(lf)        WHEN dog.ownership_group_id IS NOT NULL#(lf)            THEN dog.ownership_group_id#(lf)        ELSE '00000000-0000-0000-0000-000000000000'#(lf)    END AS ownership_group_id,#(lf)    STRING_AGG(#(lf)        deliverable_tag.tag_name,#(lf)        ', ' ORDER BY deliverable_tag.tag_name#(lf)    ) AS tag_names#(lf)#(lf)FROM trutesta_client_deliverable.deliverable AS deliverable#(lf)#(lf)LEFT JOIN trutesta_crm.customer AS customer#(lf)    ON deliverable.receive_customer_id = customer.id#(lf)#(lf)LEFT JOIN trutesta_client_deliverable.deliverable_tag AS deliverable_tag#(lf)    ON deliverable.id = deliverable_tag.deliverable_id#(lf)#(lf)LEFT JOIN trutesta_client_deliverable.deliverable_ownership_group AS dog#(lf)    ON deliverable.id = dog.deliverable_id#(lf)#(lf)WHERE#(lf)    (deliverable.date_revised IS NULL#(lf)     OR CAST(deliverable.date_revised AS DATE) <= CURRENT_DATE)#(lf)AND#(lf)    (deliverable.date_issued IS NULL#(lf)     OR CAST(deliverable.date_issued AS DATE) <= CURRENT_DATE)#(lf)#(lf)GROUP BY#(lf)    deliverable.id,#(lf)    dog.id,#(lf)    dog.ownership_group_id,#(lf)    customer.country_iso_code;", CreateNavigationProperties = false]),
  #"Changed column type" = Table.TransformColumnTypes(Source, {{"date_issued", type date}, {"date_expires", type date}, {"date_revised", type date}}),
  #"Renamed columns 1" = Table.RenameColumns(#"Changed column type", {{"date_issued", "Date Issued"}, {"date_revised", "Date Revised"}, {"date_expires", "Date Expires"}}),
  #"Added custom" = Table.AddColumn(#"Renamed columns 1", "Custom", each Text.Format(URL, {[id]})),
  #"Transform columns" = Table.TransformColumnTypes(#"Added custom", {{"Custom", type text}}),
  #"Renamed columns" = Table.RenameColumns(#"Transform columns", {{"Custom", "URL"}})
in
  #"Renamed columns";
shared deliverable_type = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 5, 0), CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_client_deliverable", Item = "deliverable_type"]}[Data],
  #"Removed columns" = Table.RemoveColumns(#"Navigation 1", {"deliverable_watermark_policy_id", "resource_library_id", "checklist_document_id"})
in
  #"Removed columns";
shared DeliverableDFLastUpdate = let
    Source = DateTimeZone.UtcNow(),
    #"Convert to table" = Table.FromValue(Source),
    #"Renamed columns" = Table.RenameColumns(#"Convert to table", {{"Value", "Updated Time in UTC"}})
in
    #"Renamed columns";
shared DBName = "gbs-trutesta-sandbox-prod" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text, List = {"gbs-trutesta-sandbox", "gbs-trutesta-production", "gbs-trutesta-qa", "gbs-trutesta-sandbox-prod"}, DefaultValue = "gbs-trutesta-qa"];
shared deliverable_hold_reason = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_client_deliverable", Item = "deliverable_hold_reason"]}[Data]
in
  #"Navigation 1";
shared DeliverableOwnershipGroup = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 3, 0), Query = "select distinct deliverable_ownership_group.deliverable_id, deliverable_ownership_group.ownership_group_id#(lf)FROM trutesta_client_deliverable.deliverable_ownership_group#(lf)"])
in
  Source;
shared ownership_group = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  Navigation = Source{[Schema = "trutesta_client_deliverable", Item = "ownership_group"]}[Data]
in
  Navigation;
shared DeliverableUser = let
  Source = PostgreSQL.Database("localhost", DBName, [CommandTimeout = #duration(0, 0, 3, 0), Query = "select distinct deliverable_ownership_group.deliverable_id, ownership_group_user.tenant_user_id#(lf)FROM trutesta_client_deliverable.deliverable_ownership_group#(lf)INNER JOIN trutesta_client_deliverable.ownership_group ON ownership_group.id = deliverable_ownership_group.ownership_group_id#(lf)INNER JOIN trutesta_client_deliverable.ownership_group_user ON ownership_group_user.ownership_group_id = ownership_group.id "])
in
  Source;
shared Deliverables_DF_Version = let
  Source = Version,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "Version"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"Version", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"Version", null}})
in
  #"Replace errors";
shared Version = "1.0.3" meta [IsParameterQuery = true, IsParameterQueryRequired = true, Type = type text];
shared Deliverables_DF_DBName = let
  Source = DBName,
  #"Converted to Table" = #table(1, {{Source}}),
  #"Renamed Columns" = Table.RenameColumns(#"Converted to Table", {{"Column1", "DBName"}}),
  #"Transform columns" = Table.TransformColumnTypes(#"Renamed Columns", {{"DBName", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"DBName", null}})
in
  #"Replace errors";
shared deliverable_tag = let
  Source = PostgreSQL.Database("localhost", DBName, [CreateNavigationProperties = false]),
  #"Navigation 1" = Source{[Schema = "trutesta_client_deliverable", Item = "deliverable_tag"]}[Data],
  #"Grouped rows" = Table.Group(#"Navigation 1", {"deliverable_id"}, {{"tags", each _, type nullable table[id = text, tenant_id = text, deliverable_id = text, tag_name = text, date_created = datetime, created_by_name = nullable text, date_last_updated = nullable datetime, lastupdated_by_name = nullable text]}}),
  #"Added custom" = Table.AddColumn(#"Grouped rows", "tag", each Text.Combine(List.Sort(List.Transform([tags][tag_name], Text.From)), ", ")),
  #"Removed columns" = Table.RemoveColumns(#"Added custom", {"tags"}),
  #"Transform columns" = Table.TransformColumnTypes(#"Removed columns", {{"tag", type text}}),
  #"Replace errors" = Table.ReplaceErrorValues(#"Transform columns", {{"tag", null}})
in
  #"Replace errors";
shared documents_on_hold = let
  Source = PostgreSQL.Database("localhost", DBName, [Query = "SELECT distinct rd.id, rd.date_last_updated,rd.document_category, rev.deliverable_id, rd.document_id, rd.document_state, rd.deliverable_hold_reason_id#(lf)from trutesta_client_deliverable.deliverable d#(lf)inner join trutesta_client_deliverable.revision rev on rev.id = d.current_revision_id#(lf)inner join trutesta_client_deliverable.revision_document rd on rd.revision_id = rev.id#(lf)where rd.deliverable_hold_reason_id is not null", CreateNavigationProperties = false])
in
  Source;
shared URL = "https://intertek-sandbox.trutesta.io/client-deliverables/#{0}/details" meta [IsParameterQuery = true, IsParameterQueryRequired = false, Type = type text, List = {"https://intertek-sandbox.trutesta.io/client-deliverables/#{0}/details", "https://trutesta.intertek.com/client-deliverables/#{0}/details"""}, DefaultValue = "https://intertek-sandbox.trutesta.io/client-deliverables/#{0}/details"];
