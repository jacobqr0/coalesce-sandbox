@id("1a97be95-f148-4a1c-9aec-17e4a0c60e9d")
@nodeType("snowflake-base-node-types:::SQLWork")
@materializationType("view")
SELECT
    PS_PARTKEY,
    PS_SUPPKEY,
    PS_AVAILQTY,
    PS_SUPPLYCOST,
    PS_COMMENT
FROM {{ ref("SOURCE_LOCATION", "PARTSUPP") }}
