create database [ECommerce];
USE [ECommerce];
select * from ECommerce;

-- 1. Total number of customers
SELECT COUNT(*) AS total_customers FROM ECommerce;

-- 2. Count by Gender
SELECT Gender, COUNT(*) AS Total_count FROM ECommerce GROUP BY Gender;

-- 3. Average Age and Average Annual Income
SELECT AVG(Age) AS average_age,
AVG([Annual Income]) AS average_income
FROM ECommerce;

-- 4. Number of customers in each city
SELECT Location, COUNT(*) AS customer_count 
FROM ECommerce
GROUP BY Location
ORDER BY customer_count DESC;

-- 5. Which city has the highest average income? (High Value Market)
SELECT Location, Round(AVG([Annual Income]), 2) AS avg_income 
FROM ECommerce GROUP BY Location ORDER BY avg_income DESC;

-- 6. Age Group Analysis - Which age group spends more time on site?
SELECT  
  CASE 
    WHEN Age BETWEEN 18 AND 30 THEN 'Young (18-30)'
    WHEN Age BETWEEN 31 AND 50 THEN 'Adult (31-50)'
    ELSE 'Senior (50+)'
  END AS age_group,
  COUNT(*) AS total_customers,
  Round(AVG([Time on Site]), 2) AS avg_time_on_site
FROM ECommerce GROUP BY Age;

-- 7. Income Segment vs Time on Site
SELECT 
  CASE 
    WHEN [Annual Income] < 50000 THEN 'Low Income'
    WHEN [Annual Income] BETWEEN 50000 AND 80000 THEN 'Medium Income'
    ELSE 'High Income'
  END AS income_segment,
  Round(AVG([Time On Site]), 2) AS avg_time
FROM ECommerce GROUP BY [Annual Income];

-- 8. Gender wise average time spent on site
SELECT Gender, Round(AVG([Time On Site]), 2) AS avg_time FROM ECommerce GROUP BY Gender;

-- 9. Top 5 most engaged customers
SELECT [Customer ID], Age, Location, [Time On Site] 
FROM ECommerce ORDER BY [Time On Site] DESC;

-- 10. Highest earning customer from each Location (Window Function)
SELECT [Customer ID], Location, [Annual Income] FROM ECommerce; 

SELECT * FROM (
  SELECT [Customer ID], Location, [Annual Income],
  RANK() OVER(PARTITION BY Location ORDER BY [Annual Income] DESC) AS rnk
  FROM ECommerce
) AS ranked
WHERE rnk = 1;

-- 11. Sentiment Analysis from Product Review
SELECT [Customer ID], [Product Reviews] FROM ECommerce 
WHERE [Product Reviews] LIKE '%Great%' 
OR [Product Reviews] LIKE '%love%' 
OR [Product Reviews] LIKE '%Great prod%';

SELECT 'Great' AS keyword, COUNT(*) AS count 
FROM ECommerce WHERE [Product Reviews] LIKE '%Great%'
UNION ALL
SELECT 'love' AS keyword, COUNT(*) AS count 
FROM ECommerce WHERE [Product Reviews] LIKE '%love%'
UNION ALL
SELECT 'Great prod' AS keyword, COUNT(*) AS count 
FROM ECommerce WHERE [Product Reviews] LIKE '%Great prod%';

-- 12. Compare each city's performance with overall average time
SELECT Location, round(AVG([Time On Site]), 2) AS city_avg_time,
CASE 
  WHEN round(AVG([Time On Site]), 2) > (SELECT round(AVG([Time On Site]), 2) FROM ECommerce) 
  THEN 'Above Average Engagement'
  ELSE 'Below Average Engagement'
END AS performance
FROM ECommerce
GROUP BY Location;

--- E-COMMERCE CUSTOMER ANALYSIS REPORT :
1. Executive Summary:
    Analysis of customer data was conducted based on Location, Income, Age, Group, and Time-On-Site Behavior to identify high-value customer segments.

2. Key Insights:
    a) Location Insight: City D = 12, City E = 6, and City F = 5 have the highest concentration of customers. 
    These three cities represent the core market and should be the primary focus for marketing campaigns.
   
    b) High-Income Customer Behavior: There is a strong positive correlation between annual income and time spent on the site.
    Customers with an annual income greater than $80k spend an average of over 300 seconds on the site. 
    This indicates that high-income users conduct more research before making a purchase decision.
   
    c) Age Demographics: The Adult segment (31-50 years) has the highest average annual income and shows the most stable browsing behavior. 
    In contrast, the Young segment (18-30 years) shows highly fluctuating time on site, indicating impulsive browsing.

3. Business Recommendation: 
    We recommend launching a Premium Loyalty & Assistance Program for customers with High Income + High Time on Site. 
    Offer them:
    a) Detailed product comparisons
    b) Personalized assistance / Live chat support
    c) Early access to premium products
    
  This will help convert high-intent researchers into loyal buyers.