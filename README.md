# Bangalore Zomato Restaurant Analytics — Power BI Project Kit

## Dataset profile
- Rows: 8,923
- Columns after cleaning/derived fields: 23
- Unique areas: 169
- Dinner rating missing values: 5,325 (source uses "-" for unavailable ratings)
- Delivery rating missing values: 1,131
- Exact duplicate rows in source: 0
- Restaurant names can repeat; use URL as the restaurant listing key where appropriate.

## Important data caveats
- The source has 8,923 restaurant listings. This is not a time-series dataset, so avoid time-trend claims.
- Dinner and delivery ratings are converted to numeric; "-" is treated as blank, not zero.
- Home delivery is highly prevalent in this extract (8,904 of 8,923 records). This slicer may have limited discriminatory value.
- AverageCost is a numeric source field; confirm the source's serving basis before labeling it "per person".
- The data contains restaurant names, URLs, addresses and phone numbers. Do not publish personal/private data; review whether phone numbers should be removed from a public GitHub repository.
- The data appears to be a historical Zomato extract; do not describe it as live/current restaurant data.

## Suggested report pages

### Page 1 — Executive Overview
- KPI cards: Restaurant Count, Average Restaurant Cost, Average Dinner Rating, Average Delivery Rating, Total Reviews.
- Bar chart: Top 10 areas by restaurant count (Area Clean).
- Bar chart: Restaurant count by rating band (create rating bands in Power Query or DAX).
- Donut: Veg-only vs other restaurants.
- Slicers: Area Clean, cuisine, Veg-only, takeaway, indoor seating.

### Page 2 — Cuisine & Area Insights
- Bar chart: Top cuisines (split Cuisines by comma into rows in a separate Cuisine Bridge table in Power Query).
- Bar chart: Top 10 areas by average dinner rating.
- Matrix: Area Clean by cuisine with restaurant count and average rating.
- Slicers: Area Clean, cuisine, Veg-only.

### Page 3 — Ratings & Service Analysis
- Scatter chart: Average Dinner Rating vs AverageCost; size = Total Reviews; details = Name.
- Clustered bar: Average Dinner Rating vs Average Delivery Rating by area.
- KPI cards: Home Delivery Restaurants, Takeaway Restaurants, Indoor Seating Restaurants, Vegetarian Only Restaurants.
- Table: Restaurant, Area, Cuisines, Dinner Ratings, Delivery Ratings, AverageCost, Total Reviews, URL.
- Slicers: rating range, area, service options.

## Setup
1. Extract this ZIP to a stable folder, e.g. `C:\PowerBI\`.
2. Open Power BI Desktop → Get Data → Text/CSV → select `Bangalore_Zomato_Cleaned.csv`.
3. Load the table and rename it exactly **Bangalore Zomato** (the DAX measures use this name).
4. Import `Bangalore_Zomato_Theme.json` via View → Themes → Browse for themes.
5. Create measures by copying `DAX_Measures.dax` into Modeling → New measure, one measure at a time.
6. Apply the page layouts above. Use URL as the unique listing identifier; do not use restaurant Name alone because names repeat.
7. For cuisine analysis, duplicate the query, keep URL and Cuisines, split Cuisines by delimiter comma into rows, trim values, remove blanks, and name it **Restaurant Cuisine**. Relate it to the main table using URL (many-to-one from bridge to restaurant listing, or use a proper bridge design).
8. Save the report as `Bangalore_Zomato_Analytics.pbix`.

## Files
- `Bangalore_Zomato_Cleaned.csv` — cleaned data for Power BI import.
- `DAX_Measures.dax` — core measures.
- `Power_Query_M_Code.pq` — starter M code (update the local file path before use).
- `Bangalore_Zomato_Theme.json` — theme colors.
