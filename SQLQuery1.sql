-- 1. KPIs Globales de Retención y Capital en Riesgo
SELECT 
    COUNT(*) AS total_clientes,
    SUM(CAST(Exited AS INT)) AS clientes_perdidos,
    ROUND(AVG(CAST(Exited AS FLOAT)) * 100, 2) AS churn_rate_pct,
    ROUND(SUM(Balance), 0) AS balance_total_banco,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 0) AS capital_perdido_churn
FROM bank_churn;

-- 2. Tasa de Fuga por País y Estado de Actividad
SELECT 
    Geography,
    CASE WHEN IsActiveMember = 1 THEN 'Activo' ELSE 'Inactivo' END AS estado_actividad,
    COUNT(*) AS total_clientes,
    SUM(CAST(Exited AS INT)) AS clientes_perdidos,
    ROUND(AVG(CAST(Exited AS FLOAT)) * 100, 2) AS churn_rate_pct,
    ROUND(AVG(Balance), 0) AS balance_promedio
FROM bank_churn
GROUP BY Geography, IsActiveMember
ORDER BY churn_rate_pct DESC;

-- 3. Fuga según Número de Productos Bancarios
SELECT 
    NumOfProducts,
    COUNT(*) AS total_clientes,
    SUM(CAST(Exited AS INT)) AS clientes_perdidos,
    ROUND(AVG(CAST(Exited AS FLOAT)) * 100, 2) AS churn_rate_pct
FROM bank_churn
GROUP BY NumOfProducts
ORDER BY NumOfProducts ASC;

-- 4. Vista analítica lista para Power BI
CREATE OR ALTER VIEW vw_bank_churn_analytics AS
SELECT 
    CustomerId,
    Geography,
    Gender,
    Age,
    CASE 
        WHEN Age < 30 THEN '< 30 años'
        WHEN Age BETWEEN 30 AND 44 THEN '30 - 44 años'
        WHEN Age BETWEEN 45 AND 59 THEN '45 - 59 años'
        ELSE '60+ años'
    END AS rango_edad,
    Tenure AS antiguedad_anios,
    CreditScore,
    Balance,
    CASE 
        WHEN Balance = 0 THEN 'Sin Saldo ($0)'
        WHEN Balance < 100000 THEN 'Saldo Medio (<100k)'
        ELSE 'Saldo Alto (>100k)'
    END AS segmento_saldo,
    NumOfProducts,
    CASE WHEN HasCrCard = 1 THEN 'Con Tarjeta' ELSE 'Sin Tarjeta' END AS tarjeta_credito,
    CASE WHEN IsActiveMember = 1 THEN 'Activo' ELSE 'Inactivo' END AS estado_actividad,
    EstimatedSalary,
    CAST(Exited AS INT) AS Exited,
    CASE WHEN Exited = 1 THEN 'Fuga (Churn)' ELSE 'Retenido' END AS estado_cliente
FROM bank_churn;