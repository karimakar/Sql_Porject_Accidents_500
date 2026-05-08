USE Accidents
-- how much time does each accident take?

SELECT 
    ID,
    Start_Time,
    End_Time,
    DATEDIFF(YEAR, Start_Time, End_Time) AS Duration_year
FROM US_Accidents
WHERE DATEDIFF(YEAR, Start_Time, End_Time) != 0
ORDER BY Duration_year DESC;



-- how many accidents happen in each year? 
SELECT YEAR(Start_Time) AS Year, COUNT(*) AS Accident_Count
FROM US_Accidents
GROUP BY YEAR(Start_Time)
ORDER BY Accident_Count DESC;


-- the most number of accidents happend in all quarters of the years
SELECT DATEPART(QUARTER,Start_Time) AS QUARTER, COUNT(*) AS Accident_Count
FROM US_Accidents
GROUP BY DATEPART(QUARTER,Start_Time)
ORDER BY Accident_Count DESC;


-- how many accidents happen in each month?
SELECT MONTH(Start_Time) AS Month, COUNT(*) AS Accident_Count
FROM US_Accidents
GROUP BY MONTH(Start_Time)
ORDER BY Accident_Count DESC;

-- How many accidents happen in each day of weeks?
SELECT DAY(Start_Time)
AS Day_of_Weeks, COUNT(*) AS Accident_Count
FROM US_Accidents
GROUP BY DAY(Start_Time)
ORDER BY Accident_Count DESC;

--- how many accidents happend in the weeks of year?

SELECT  DATEPART(week,Start_Time)
AS Week, COUNT(*) AS Accident_Count
FROM US_Accidents
GROUP BY DATEPART(week,Start_Time)
ORDER BY Accident_Count DESC;

--- the most accidents happend in 6 days (friday) of weeknd
 
SELECT DATEPART(WEEKDAY,Start_Time)
        AS Week_days,
        DATENAME(WEEKDAY,Start_time) AS 
        Week_day_name, COUNT(*) AS Accident_Count
FROM US_Accidents
GROUP BY DATEPART(WEEKDAY,Start_Time),
         DATENAME(WEEKDAY,Start_time)
ORDER BY Accident_Count DESC;


-- wich time of day the most accidents happen?

SELECT DATEPART(HOUR,Start_Time) AS Hour_of_day,
COUNT(*) AS Accident_Count
FROM US_Accidents
GROUP BY DATEPART(HOUR,Start_Time)
ORDER BY Accident_Count DESC;

-- wich time of day the most accidents end?
SELECT DATEPART(HOUR,End_Time) AS Hour_of_day,
COUNT(*) AS Accident_Count
FROM US_Accidents
GROUP BY DATEPART(HOUR,End_Time)
ORDER BY Accident_Count DESC;


          -- accidents  10 Most per hour / per day
SELECT  TOP 10
    DATENAME(WEEKDAY, Start_Time) AS Day_Name,
    DATEPART(HOUR, Start_Time) AS Hour,
    COUNT(*) AS Accident_Count
FROM US_Accidents
GROUP BY 
    DATENAME(WEEKDAY, Start_Time),
    DATEPART(HOUR, Start_Time)
ORDER BY Accident_Count DESC;