@id("e26a8883-de6d-4458-aa44-7acb46ec4396")
@nodeType("snowflake-base-node-types:::SQLWork")
@materializationType("view")
SELECT
    N_NATIONKEY,
    N_NAME,
    N_REGIONKEY,
    N_COMMENT
FROM {{ ref("SOURCE_LOCATION", "NATION") }}
