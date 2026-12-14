@id("3d4e4c07-1860-4d6d-ad47-0417b930534f")
@nodeType("snowflake-base-node-types:::SQLWork")
@materializationType("view")
SELECT
    P_PARTKEY,
    P_NAME,
    P_MFGR,
    P_BRAND,
    P_TYPE,
    P_SIZE,
    P_CONTAINER,
    P_RETAILPRICE,
    P_COMMENT
FROM {{ ref("SOURCE_LOCATION", "PART") }}
