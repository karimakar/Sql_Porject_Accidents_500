# 🚗 US Accidents Data Analysis & Visualization

## 📌 Project Overview

This project analyzes the US Accidents dataset using SQL to uncover
patterns and trends in road accidents. It also includes geospatial
visualization of accident locations.

## 📊 Objectives

-   Analyze accidents by state, city, and time
-   Study weather and environmental impact
-   Evaluate accident severity
-   Visualize accident locations on maps

## 🗂️ Dataset

Main table: US_Accidents
[SQL_PROJECT_ACCIDENTS_500](/accidents.sql)

## 🧠 Key Analysis

-   Time-based trends (year, month, hour)
-   Location hotspots
-   Weather impact
-   Severity distribution
-   Infrastructure factors

## 🗺️ Visualization

-   1000 accident points mapped

![1000 accident points mapped](assets\acci.PNG)

-    static maps generated
![1000 accident points mapped](assets\accidents_map.png)

- location type 
![1000 accident points mapped](assets\accidents_by_feature.png)
- Accidents by years
![Accidents by year](assets\accidents_per_year.png)
- day visualization
![Accidents by year](assets\days_visualization.png)
- severity 
![Severity](assets\severty.PNG)
- most dangerous places
[most high accidents cities](assets\bycity.PNG)
- 10 most weather condition_causes_accidents
[10 most weather condition_causes_accidents](assets\weather_condition.PNG)

## 🧾 Example SQL

``` sql
SELECT TOP 1000 City, State, Start_Lat, Start_Lng FROM US_Accidents
WHERE Start_Lat IS NOT NULL AND Start_Lng IS NOT NULL;

```
``` sql
SELECT distinct Severity ,COUNT(Severity) AS
    count_severity,Severity * COUNT(*) AS 
    Risk_Score,
    CASE 
        WHEN Severity = 1 THEN 'Minor'
        WHEN Severity =2 THEN 'Moderate'
        WHEN Severity =3 THEN 'Serious'
        WHEN Severity =4 THEN 'Critical'
        ELSE 'Severe / Fatal'
    END AS LEVEL
FROM US_Accidents
GROUP BY Severity
ORDER BY COUNT(Severity) DESC;
```
``` sql
SELECT TOP 10 
    Weather_Condition, 
    COUNT(*) AS accident_count,
    ROUND(AVG(Severity), 2) AS avg_severity
FROM US_Accidents
WHERE Weather_Condition IS NOT NULL
GROUP BY Weather_Condition
ORDER BY accident_count DESC;
```
``` sql
SELECT TOP 10 
       State,
       City,
       COUNT(*) AS total_accidents
FROM US_Accidents
GROUP BY State, City
ORDER BY total_accidents DESC;


```


## ⚙️ Tools

-   SQL Server
-   Excel
-   Chatgpt


## 📁 Structure

- accidents.sql
- accidents.sql
-   README.md

## 🚀 Future Work

-   Dashboard (Power BI/Tableau)
-   ML prediction models
## key Insights

- Signals have the highest number of accidents (74,035).
- Crossings are also high (56,253), indicating pedestrian-heavy risk areas.
- Junctions are moderate (37,007).
- Stop signs have the lowest (14,063).

- Fair weather dominates accident conditions
- Fair weather accounts for the highest number of accidents (166,053), roughly  5× more than the next category (Mostly Cloudy: 65,398).
- This likely reflects exposure bias — fair weather occurs more frequently, so more vehicles are on the road.
- Light Rain (22,718), Light Snow (8,233), and Fog (6,445) together represent only about 7% of total accidents in this table.
- Drivers may reduce speed or avoid travel in poor weather, explaining the lower counts, even though risk per trip might still be higher.