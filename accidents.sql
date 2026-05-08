
USE Accidents;




-- how many accidents happen in each state?
SELECT State ,COUNT(*) AS Accident_Count FROM US_Accidents
GROUP BY State ORDER BY COUNT(*) DESC;

--                      how many accidents happen in each city?
SELECT City ,COUNT(*) FROM US_Accidents
GROUP BY City ORDER BY COUNT(*) DESC;

--                             how many accidents happen in each weather condition?
SELECT Weather_Condition,COUNT(*) as Accident_Count
FROM US_Accidents
GROUP BY Weather_Condition
ORDER BY Accident_Count DESC;


--                             how many accidents happen in stop sign?
SELECT  Stop, COUNT(*) AS Accident_Count
FROM US_Accidents
GROUP BY Stop
ORDER BY Accident_Count DESC;

--                          how many accidents happen in Crossing?
SELECT Crossing, COUNT(*) AS Accident_Count
FROM US_Accidents
GROUP BY Crossing
ORDER BY Accident_Count DESC;

                     -- how many accidents happen in Sunrise_Sunset? 
-- the most accidenst happend in the day 
SELECT Sunrise_Sunset, COUNT(*) AS Accident_Count
FROM US_Accidents
GROUP BY Sunrise_Sunset
ORDER BY Accident_Count DESC;


--                            how many accidents happen in Wind_Direction?
SELECT Wind_Direction,COUNT(*) as Wind_Direction_Count FROM US_Accidents
WHERE Wind_Direction IS NOT NULL
GROUP BY Wind_Direction
ORDER BY Wind_Direction_Count DESC;


--                             average Wind_Speed_mph by state?
SELECT State,ROUND(AVG(Wind_Speed_mph), 2) AS Avg_Wind_Speed FROM US_Accidents
WHERE Wind_Speed_mph IS NOT NULL
GROUP BY State
ORDER BY AVG(Wind_Speed_mph) DESC;

                                  -- average Humidity by state?
SELECT State,ROUND(AVG(Humidity), 2) AS Avg_Humidity FROM US_Accidents
WHERE Humidity IS NOT NULL
GROUP BY State
ORDER BY AVG(Humidity) DESC;

                                  -- average Visibility by state?
SELECT State,ROUND(AVG(Visibility_mi), 2) AS Avg_Visibility FROM US_Accidents
WHERE Visibility_mi IS NOT NULL
GROUP BY State
ORDER BY AVG(Visibility_mi) DESC;

--                             average Temperature by state?
SELECT State,ROUND(AVG(Temperature_F), 2) AS Avg_Temperature FROM US_Accidents
WHERE Temperature_F IS NOT NULL
GROUP BY State
ORDER BY AVG(Temperature_F) DESC;

--                            average wind chill by state?
SELECT State,ROUND(AVG(Wind_Chill_F), 2) AS Avg_Wind_Chill FROM US_Accidents
WHERE Wind_Chill_F IS NOT NULL
GROUP BY State
ORDER BY AVG(Wind_Chill_F) DESC;




--                            ranking percentage of accidents in State?

SELECT State , COUNT(*) AS Accident_Count, 
       ROUND((COUNT(*) * 100.0 / (SELECT COUNT(*) FROM US_Accidents)), 2) AS Percentage
FROM US_Accidents
GROUP BY State
ORDER BY Accident_Count DESC;

--                    how many distance impacted by accidents in each state?
SELECT State, ROUND(SUM(Distance_mi), 2) AS Total_Distance_Impacted
FROM US_Accidents
WHERE Distance_mi IS NOT NULL
GROUP BY State
ORDER BY Total_Distance_Impacted DESC;

                    -- avg distance impacted by accidents in each state?

SELECT State, ROUND(AVG(Distance_mi), 2) AS Avg_Distance_Impacted
FROM US_Accidents
WHERE Distance_mi IS NOT NULL
GROUP BY State
ORDER BY Avg_Distance_Impacted DESC;



--                              Severity Analysis
                      -- how many accidents happen in each severity?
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

-- how many accidents happen in BUMP?
SELECT BUMP, COUNT(*) AS BUMP_Count FROM US_Accidents
WHERE BUMP IS NOT NULL
GROUP BY BUMP
ORDER BY BUMP_Count DESC;

-- how many accidents happend with Junction
SELECT Junction, COUNT(*) AS Junction_Count FROM US_Accidents
WHERE Junction IS NOT NULL
GROUP BY Junction
ORDER BY Junction_Count DESC;

 
 

    
                             -- 1 the most dangerous location for accidents

SELECT City, State, COUNT(*) AS Accident_Count
FROM US_Accidents
WHERE City IS NOT NULL AND State IS NOT NULL
GROUP BY City, State
ORDER BY Accident_Count DESC

                 -- 2 the top 1000 accidents with location (latitude and longitude)
SELECT TOP 1000 
    City,
    State,
    Start_Lat,
    Start_Lng
FROM US_Accidents
WHERE Start_Lat IS NOT NULL 
  AND Start_Lng IS NOT NULL
 ;


                           --3. Severity Distribution
             -- This helps identify the most common impact level of accidents.
SELECT 
    Severity, 
    COUNT(*) AS accident_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(), 2) AS percentage
FROM US_Accidents
GROUP BY Severity
ORDER BY Severity;

-- 1. General Summary Statistics
SELECT 
    COUNT(*) AS total_accidents,
    AVG(Severity) AS average_severity,
    MIN(Start_Time) AS data_start_date,
    MAX(Start_Time) AS data_end_date
FROM US_Accidents;

                            -- 4. Impact of Weather Conditions
-- We analyze the top 10 weather conditions by accident frequency and their average severity.
SELECT TOP 10 
    Weather_Condition, 
    COUNT(*) AS accident_count,
    ROUND(AVG(Severity), 2) AS avg_severity
FROM US_Accidents
WHERE Weather_Condition IS NOT NULL
GROUP BY Weather_Condition
ORDER BY accident_count DESC;

                                  --5. most 12 high accidents Street
SELECT  TOP 12 COUNT(Street) AS COUNT_Street,Street FROM US_Accidents
GROUP BY Street
ORDER BY COUNT(Street) DESC 



                                    -- 6. Infrastructure Factors
          -- Checking which infrastructure markers (Signals, Junctions, etc.) correlate with most accidents.
SELECT 
    SUM(CASE WHEN Traffic_Signal = 'True' THEN 1 ELSE 0 END) AS accidents_at_signal,
    SUM(CASE WHEN Junction = 'True' THEN 1 ELSE 0 END) AS accidents_at_junction,
    SUM(CASE WHEN Crossing = 'True' THEN 1 ELSE 0 END) AS accidents_at_crossing,
    SUM(CASE WHEN Stop = 'True' THEN 1 ELSE 0 END) AS accidents_at_stop_sign
FROM  US_Accidents;


                             -- 6. Visibility vs Severity
           -- Categorizing visibility into brackets to see if low visibility leads to higher severity.
SELECT 
    CASE 
        WHEN Visibility_mi <= 1 THEN '0-1 mi (Low)'
        WHEN Visibility_mi <= 5 THEN '1-5 mi (Moderate)'
        ELSE '5 mi+ (Clear)'
    END AS visibility_range,
    COUNT(*) AS total_accidents,
    ROUND(AVG(Severity), 2) AS avg_severity
FROM  US_Accidents
WHERE Visibility_mi IS NOT NULL
GROUP BY CASE 
        WHEN Visibility_mi <= 1 THEN '0-1 mi (Low)'
        WHEN Visibility_mi <= 5 THEN '1-5 mi (Moderate)'
        ELSE '5 mi+ (Clear)'
    END
ORDER BY avg_severity DESC;



                        -- 7. Wind Speed & Temperature Analysis
              -- Using numeric variables to identify dangerous driving conditions.
SELECT 
    CASE 
        WHEN Wind_Speed_mph < 5 THEN '0-5 mph (Calm)'
        WHEN Wind_Speed_mph < 15 THEN '5-15 mph (Breeze)'
        WHEN Wind_Speed_mph < 30 THEN '15-30 mph (Windy)'
        ELSE '30 mph+ (Gale/High Wind)'
    END AS wind_condition,
    CASE 
        WHEN Temperature_F <= 32 THEN 'Freezing'
        WHEN Temperature_F <= 50 THEN 'Cold'
        WHEN Temperature_F <= 80 THEN 'Mild/Warm'
        ELSE 'Hot'
    END AS temp_category,
    COUNT(*) AS total_accidents,
    ROUND(AVG(Severity), 2) AS avg_severity
FROM US_Accidents
WHERE Wind_Speed_mph IS NOT NULL 
  AND Temperature_F IS NOT NULL
 GROUP BY 
CASE 
        WHEN Wind_Speed_mph < 5 THEN '0-5 mph (Calm)'
        WHEN Wind_Speed_mph < 15 THEN '5-15 mph (Breeze)'
        WHEN Wind_Speed_mph < 30 THEN '15-30 mph (Windy)'
        ELSE '30 mph+ (Gale/High Wind)'
    END ,
    CASE 
        WHEN Temperature_F <= 32 THEN 'Freezing'
        WHEN Temperature_F <= 50 THEN 'Cold'
        WHEN Temperature_F <= 80 THEN 'Mild/Warm'
        ELSE 'Hot'
    END 

ORDER BY total_accidents DESC;

                      ---------- the 10 most dangerous city in states 
SELECT TOP 10 
       State,
       City,
       COUNT(*) AS total_accidents
FROM US_Accidents
GROUP BY State, City
ORDER BY total_accidents DESC;

SELECT top 2 * FROM US_Accidents;
