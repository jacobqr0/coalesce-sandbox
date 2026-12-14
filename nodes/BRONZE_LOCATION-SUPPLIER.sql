@id("41059882-f180-4330-9043-2be403888f1d")
@nodeType("snowflake-base-node-types:::SQLWork")
@materializationType("view")
SELECT
    S_SUPPKEY,
    S_NAME,
    S_ADDRESS,
    S_NATIONKEY,
    S_PHONE,
    S_ACCTBAL,
    S_COMMENT
FROM {{ ref("SOURCE_LOCATION", "SUPPLIER") }}
