// Create a text parameter named WorkbookPath with the full path to Netflix.xlsx.
let
    Source = Excel.Workbook(File.Contents(WorkbookPath), null, true),
    Netflix_Sheet = Source{[Item="Netflix",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Netflix_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"index", Int64.Type}, {"id", type text}, {"title", type text}, {"release_year", Int64.Type}, {"description", type text}, {"type", type text}, {"runtime", type duration}, {"age_certification", type text}, {"imdb_id", type text}, {"imdb_score", type number}, {"imdb_votes", Int64.Type}}),
    #"Reordered Columns" = Table.ReorderColumns(#"Changed Type",{"index", "id", "title", "type", "description", "release_year", "age_certification", "imdb_votes", "runtime", "imdb_id", "imdb_score"}),
    #"Replaced Value" = Table.ReplaceValue(#"Reordered Columns",null,"Unknown",Replacer.ReplaceValue,{"age_certification"}),
    #"Removed Errors" = Table.RemoveRowsWithErrors(#"Replaced Value", {"imdb_votes"}),
    #"Replaced Value1" = Table.ReplaceValue(#"Removed Errors","Unknown","Not_Available",Replacer.ReplaceText,{"age_certification"}),
    #"Sorted Rows" = Table.Sort(#"Replaced Value1",{{"imdb_score", Order.Descending}}),
    #"Filtered Rows" = Table.SelectRows(#"Sorted Rows", each true),
    #"Sorted Rows1" = Table.Sort(#"Filtered Rows",{{"title", Order.Ascending}}),
    #"Replaced Value2" = Table.ReplaceValue(#"Sorted Rows1","#ABtalks","ABtalks",Replacer.ReplaceText,{"title"}),
    #"Replaced Value3" = Table.ReplaceValue(#"Replaced Value2","#Alive","Alive",Replacer.ReplaceText,{"title"}),
    #"Replaced Value4" = Table.ReplaceValue(#"Replaced Value3","#AnneFrank. Parallel Stories","AnneFrank. Parallel Stories",Replacer.ReplaceText,{"title"}),
    #"Replaced Value5" = Table.ReplaceValue(#"Replaced Value4","'76","76",Replacer.ReplaceText,{"title"}),
    #"Replaced Value6" = Table.ReplaceValue(#"Replaced Value5","#FollowFriday","FollowFriday",Replacer.ReplaceText,{"title"}),
    #"Replaced Value7" = Table.ReplaceValue(#"Replaced Value6","#FriendButMarried","FriendButMarried",Replacer.ReplaceText,{"title"}),
    #"Replaced Value8" = Table.ReplaceValue(#"Replaced Value7","#Rucker50","Rucker50",Replacer.ReplaceText,{"title"}),
    #"Replaced Value9" = Table.ReplaceValue(#"Replaced Value8","#realityhigh","Realityhigh",Replacer.ReplaceText,{"title"}),
    #"Renamed Columns" = Table.RenameColumns(#"Replaced Value9",{{"id", "ID"}, {"title", "Title"}, {"type", "Type"}, {"index", "Index"}, {"description", "Description"}, {"release_year", "Release_year"}, {"age_certification", "Age_certification"}, {"imdb_votes", "Imdb_votes"}, {"runtime", "Runtime"}, {"imdb_id", "Imdb_id"}, {"imdb_score", "Imdb_score"}}),
    #"Added Conditional Column" = Table.AddColumn(#"Renamed Columns", "Decade_Year", each if [Release_year] <= 1959 then "1950s" else if [Release_year] <= 1969 then "1960s" else if [Release_year] <= 1979 then "1970s" else if [Release_year] <= 1989 then "1980s" else if [Release_year] <= 1999 then "1990s" else if [Release_year] <= 2009 then "2010s" else "2020s"),
    #"Reordered Columns1" = Table.ReorderColumns(#"Added Conditional Column",{"Index", "ID", "Title", "Decade_Year", "Type", "Description", "Release_year", "Age_certification", "Imdb_votes", "Runtime", "Imdb_id", "Imdb_score"}),
    #"Changed Type1" = Table.TransformColumnTypes(#"Reordered Columns1",{{"Decade_Year", type text}}),
    #"Replaced Value10" = Table.ReplaceValue(#"Changed Type1",null,0,Replacer.ReplaceValue,{"Imdb_votes"}),
    #"Added Custom" = Table.AddColumn(#"Replaced Value10", "Custom", each [Imdb_votes]*[Imdb_score]),
    #"Changed Type2" = Table.TransformColumnTypes(#"Added Custom",{{"Custom", type number}}),
    #"Renamed Columns1" = Table.RenameColumns(#"Changed Type2",{{"Custom", "Overrall_Score"}}),
    #"Added Custom1" = Table.AddColumn(#"Renamed Columns1", "IMDB_rating_Normalized", each ([Imdb_score]-List.Min([Imdb_score]))/(List.Max([Imdb_score]))-(List.Min([Imdb_score]))),
    #"Changed Type3" = Table.TransformColumnTypes(#"Added Custom1",{{"IMDB_rating_Normalized", type number}}),
    #"Calculated Absolute Value" = Table.TransformColumns(#"Changed Type3",{{"IMDB_rating_Normalized", Number.Abs, type number}}),
    #"Trimmed Text" = Table.TransformColumns(Table.TransformColumnTypes(#"Calculated Absolute Value", {{"IMDB_rating_Normalized", type text}}, "en-US"),{{"IMDB_rating_Normalized", Text.Trim, type text}}),
    #"Removed Columns" = Table.RemoveColumns(#"Trimmed Text",{"IMDB_rating_Normalized"}),
    #"Added Custom2" = Table.AddColumn(#"Removed Columns", "Custom", each Table.AddColumn(
    #"Removed Columns",
    "Rating_normalized",
    each
        ([Imdb_score] - List.Min(#"Removed Columns"[Imdb_score]))
        /
        (List.Max(#"Removed Columns"[Imdb_score]) - List.Min(#"Removed Columns"[Imdb_score])),
    type number
)),
    #"Removed Columns1" = Table.RemoveColumns(#"Added Custom2",{"Custom"})
in
    #"Removed Columns1"
