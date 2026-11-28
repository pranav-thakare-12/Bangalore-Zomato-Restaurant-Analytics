let
    Source = Csv.Document(
        File.Contents("C:\PowerBI\Bangalore_Zomato_Cleaned.csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangedTypes = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"Name", type text}, {"URL", type text}, {"Cuisines", type text},
            {"Area", type text}, {"Area Clean", type text}, {"Timing", type text},
            {"Full_Address", type text}, {"PhoneNumber", type text},
            {"IsHomeDelivery", Int64.Type}, {"isTakeaway", Int64.Type},
            {"isIndoorSeating", Int64.Type}, {"isVegOnly", Int64.Type},
            {"Dinner Ratings", type number}, {"Dinner Reviews", Int64.Type},
            {"Delivery Ratings", type number}, {"Delivery Reviews", Int64.Type},
            {"AverageCost", type number}, {"Total Reviews", Int64.Type},
            {"Has Dinner Rating", type logical}, {"Has Delivery Rating", type logical}
        },
        "en-US"
    )
in
    ChangedTypes
