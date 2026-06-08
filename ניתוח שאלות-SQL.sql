
SELECT * 
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME LIKE '%Telco%' OR TABLE_NAME LIKE '%Status%';

SELECT TOP 10 * FROM Telco_Churn_clean_final;
SELECT TOP 10 * FROM Status_Analysis_clean_final;

SELECT COUNT(*) FROM Telco_Churn_clean_final;
SELECT COUNT(*) FROM Status_Analysis_clean_final;


--שאלה 1
-- מהו אחוז הלקוחות שנטשו את השירות לעומת אלו שנשארו?

--ספירת לקוחות לפי סטטוס נטישה
SELECT 
    churn_label,
    COUNT(*) AS customer_count
FROM dbo.Status_Analysis_clean_final
GROUP BY churn_label;

--חישוב אחוזים
SELECT 
    churn_label,
    COUNT(*) AS customer_count,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER () AS DECIMAL(5,2)) AS churn_percentage
FROM dbo.Status_Analysis_clean_final
GROUP BY churn_label;

--שאלה 2
-- מהי ההתפלגות של סוגי החוזים בקרב הלקוחות (חודשי, שנתי, דו-שנתי)?

-- ספירת לקוחות לפי סוג חוזה
SELECT
    Contract,
    COUNT(*) AS customer_count
FROM dbo.Telco_Churn_clean_final
GROUP BY Contract;

---חישוב התפלגות באחוזים
SELECT
    Contract,
    COUNT(*) AS customer_count,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER () AS DECIMAL(5,2)) AS contract_percentage
FROM dbo.Telco_Churn_clean_final
GROUP BY Contract
ORDER BY customer_count DESC;

---שאלה 3
 --מהו הממוצע והטווח של התשלום החודשי ללקוח? (Monthly Charges)


 --חישוב סטטיסטי
SELECT
    AVG(Monthly_Charge) AS avg_monthly_charge,
    MIN(Monthly_Charge) AS min_monthly_charge,
    MAX(Monthly_Charge) AS max_monthly_charge,
    STDEV(Monthly_Charge) AS std_monthly_charge
FROM dbo.Telco_Churn_clean_final;

--הטווח מחושב כהפרש בין הערך המקסימלי למינימלי
SELECT
    MAX(Monthly_Charge) - MIN(Monthly_Charge) AS monthly_charge_range
FROM dbo.Telco_Churn_clean_final;

--שאלה 4
--כמה שירותים בממוצע רכוש כל לקוח-מתוך כלל השירותים הקיימים

SELECT 
    AVG(Services_Count) AS avg_services_per_customer,
    MIN(Services_Count) AS min_services,
    MAX(Services_Count) AS max_services
FROM dbo.Telco_Churn_clean_final;


--שאלה 5
--האם שיעור הנטישה שונה בין לקוחות עם חוזה חודשי /שנתי/דו שנתי

SELECT
    t.Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN s.churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        CAST(SUM(CASE WHEN s.churn_label = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM dbo.Telco_Churn_clean_final t
JOIN dbo.Status_Analysis_clean_final s
    ON t.Customer_ID = s.customer_id
GROUP BY t.Contract
ORDER BY churn_rate_percent DESC;

--שאלה 6
--כיצד משתנה שיעור הנטישה בין לקוחות עם אינטרנט מסוג Fiber לבין לקוחות עם DSL ללא אינטרנט או?

SELECT
    t.Internet_Type,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN s.churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        CAST(SUM(CASE WHEN s.churn_label = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM dbo.Telco_Churn_clean_final t
JOIN dbo.Status_Analysis_clean_final s
    ON t.Customer_ID = s.customer_id
GROUP BY t.Internet_Type
ORDER BY churn_rate_percent DESC;

--שאלה 7
 -- האם לקוחות המשתמשים בשירותי סטרימינג נוטים להישאר יותר זמן מהלקוחות שאינם משתמשים 

 SELECT
    CASE 
        WHEN t.Streaming_TV = 'Yes'
          OR t.Streaming_Movies = 'Yes'
          OR t.Streaming_Music = 'Yes'
        THEN 'Uses Streaming Services'
        ELSE 'No Streaming Services'
    END AS streaming_usage,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN s.churn_label = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        CAST(SUM(CASE WHEN s.churn_label = 'Yes' THEN 1 ELSE 0 END) AS FLOAT)
        / COUNT(*) * 100,
        2
    ) AS churn_rate_percent
FROM dbo.Telco_Churn_clean_final t
JOIN dbo.Status_Analysis_clean_final s
    ON t.Customer_ID = s.customer_id
GROUP BY 
    CASE 
        WHEN t.Streaming_TV = 'Yes'
          OR t.Streaming_Movies = 'Yes'		
          OR t.Streaming_Music = 'Yes'
        THEN 'Uses Streaming Services'
        ELSE 'No Streaming Services'
    END
ORDER BY churn_rate_percent DESC;

--שאלה 8
--מה ההבדל בתשלום החודשי הממוצע בין לקוחות שנטשו לבין אלו שנשארו?

SELECT
    s.churn_label,
    COUNT(*) AS total_customers,
    AVG(t.Monthly_Charge) AS avg_monthly_charge,
    MIN(t.Monthly_Charge) AS min_monthly_charge,
    MAX(t.Monthly_Charge) AS max_monthly_charge
FROM dbo.Telco_Churn_clean_final t
JOIN dbo.Status_Analysis_clean_final s
    ON t.Customer_ID = s.customer_id
GROUP BY s.churn_label;

--שאלה 9
--האם קיים קשר בין משך ההתקשרות של הלקוח (Tenure) לבין סיכוי הנטישה שלו?


SELECT
    s.churn_label,
    COUNT(*) AS total_customers,
    AVG(t.Tenure_in_Months) AS avg_tenure_months,
    MIN(t.Tenure_in_Months) AS min_tenure_months,
    MAX(t.Tenure_in_Months) AS max_tenure_months
FROM dbo.Telco_Churn_clean_final t
JOIN dbo.Status_Analysis_clean_final s
    ON t.Customer_ID = s.customer_id
GROUP BY s.churn_label;

--שאלה 10
--האם קיים קשר בין רמת ההוצאה החודשית (MonthlyCharges) לבין ערך חיי הלקוח (CLTV)?

SELECT
    s.churn_label,
    AVG(t.Monthly_Charge) AS avg_monthly_charge,
    AVG(s.cltv) AS avg_cltv
FROM dbo.Telco_Churn_clean_final t
JOIN dbo.Status_Analysis_clean_final s
    ON t.Customer_ID = s.customer_id
GROUP BY s.churn_label;


--שאלה 11
--האם שביעות הרצון (Satisfaction Score) משפיעה על סיכוי הנטישה?

SELECT
    churn_label,
    COUNT(*) AS total_customers,
    AVG(satisfaction_score) AS avg_satisfaction_score,
    MIN(satisfaction_score) AS min_satisfaction_score,
    MAX(satisfaction_score) AS max_satisfaction_score
FROM dbo.Status_Analysis_clean_final
GROUP BY churn_label;

--שאלה 12

--האם מספר השירותים שהלקוח משתמש בהם קשור ישירות לרמת שביעות הרצון או לנאמנות?

--קשר בין מספר השירותים לשביעות רצון

SELECT
    s.satisfaction_score,
    AVG(t.Services_Count) AS avg_services_count,
    COUNT(*) AS total_customers
FROM dbo.Telco_Churn_clean_final t
JOIN dbo.Status_Analysis_clean_final s
    ON t.Customer_ID = s.customer_id
GROUP BY s.satisfaction_score
ORDER BY s.satisfaction_score;

--קשר בין מספר השירותים לנטישה -נאמנות

SELECT
    s.churn_label,
    AVG(t.Services_Count) AS avg_services_count,
    MIN(t.Services_Count) AS min_services,
    MAX(t.Services_Count) AS max_services,
    COUNT(*) AS total_customers
FROM dbo.Telco_Churn_clean_final t
JOIN dbo.Status_Analysis_clean_final s
    ON t.Customer_ID = s.customer_id
GROUP BY s.churn_label;













