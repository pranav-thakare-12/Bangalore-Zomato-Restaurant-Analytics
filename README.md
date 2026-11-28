# Bangalore Zomato Restaurant Analytics Dashboard

An interactive Power BI dashboard built to analyze Bangalore restaurant data and understand restaurant distribution, customer ratings, cuisine trends, pricing, and service availability.

## Project Overview

This project explores restaurant listings in Bangalore using Power BI, Power Query, and DAX. It transforms raw restaurant data into interactive visual reports to support data-driven insights.

## Dataset Profile

- **Total Records:** 8,923 restaurant listings
- **Fields:** 23 columns after cleaning and derived fields
- **Unique Areas:** 169
- **Data Type:** Historical restaurant dataset

## Tools & Technologies

- Power BI Desktop
- Power Query
- DAX
- Microsoft Excel / CSV
- Data Cleaning and Data Visualization

## Dashboard Pages

### 1. Restaurant Overview
- Total Restaurants
- Average Dinner Rating
- Average Delivery Rating
- Average Cost
- Total Reviews
- Home Delivery Availability
- Top 10 Areas by Restaurant Count
- Top 10 Cuisines by Restaurant Count
- Top 10 Areas by Average Delivery Rating

### 2. Customer & Rating Analysis
- Top 10 Areas by Average Dinner Rating
- Top 10 Restaurants by Total Reviews
- Home Delivery Availability Distribution
- Top 10 Restaurants by Average Cost
- Top 10 Restaurants by Delivery Rating

### 3. Restaurant Performance Analysis
- Top 10 Restaurants by Dinner Rating
- Restaurant Distribution by Cuisine
- Dinner Rating vs Delivery Rating
- Restaurant Cost vs Customer Reviews
- Home Delivery Availability by Area

## Key Features

- Interactive Area and Cuisine slicers
- Cross-page slicer synchronization
- KPI cards and interactive charts
- Data cleaning and transformation using Power Query
- Custom DAX measures for business metrics

## Repository Files

- `Bangalore_Zomato_Analytics.pbix` – Power BI dashboard
- `Bangalore_Zomato_Cleaned.csv` – Cleaned dataset
- `DAX_Measures.dax` – DAX calculations
- `Power_Query_M_Code.pq` – Power Query transformation code
- Dashboard screenshots

## Important Data Notes

- This is a historical dataset, not live restaurant data.
- Missing ratings are treated as blank values, not zero.
- Home delivery availability is highly prevalent in this dataset.
- AverageCost should not be interpreted as per-person cost without confirming the source definition.
- Publicly shared datasets should not expose personal or private information.

## Project Objective

To demonstrate practical skills in data cleaning, data modeling, DAX calculations, interactive dashboard development, and analytical storytelling using Power BI.

## Author

**Pranav Thakare**

GitHub: https://github.com/pranav-thakare-12
