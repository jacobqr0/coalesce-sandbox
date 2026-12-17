@id("d92f8cc4-e336-419f-88ba-12f92abadc8a")
@nodeType("snowflake-base-node-types:::SQLWork")
@materializationType("view")
SELECT
    C_CUSTKEY,
    C_NAME,
    C_ADDRESS,
    C_NATIONKEY,
    C_PHONE,
    C_ACCTBAL,
    C_MKTSEGMENT,
    C_COMMENT
FROM {{ ref("SOURCE_LOCATION", "CUSTOMER") }}
