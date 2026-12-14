@id("956f1bc0-58b3-4549-b8f5-412f4448dc47")
@nodeType("snowflake-base-node-types:::SQLWork")
@materializationType("view")
SELECT
    R_REGIONKEY,
    R_NAME,
    R_COMMENT
FROM {{ ref("SOURCE_LOCATION", "REGION") }}
