@id("d880bc60-2e92-4501-88a4-1e695cad085a")
@nodeType("snowflake-base-node-types:::SQLWork")
@materializationType("table")
SELECT
    ORDER_DATE,
    REGION_NAME,
    SUM(TOTAL_PRICE) AS TOTAL_SALES
FROM {{ ref("SILVER_LOCATION", "CUSTOMER_ORDERS") }}
GROUP BY
    ORDER_DATE,
    REGION_NAME
