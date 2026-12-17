@id("5ea31567-c097-4262-938c-667a6de6e932")
@nodeType("snowflake-base-node-types:::SQLWork")
@materializationType("view")
SELECT
    O_ORDERKEY,
    O_CUSTKEY,
    O_ORDERSTATUS,
    O_TOTALPRICE,
    O_ORDERDATE,
    O_ORDERPRIORITY,
    O_CLERK,
    O_SHIPPRIORITY,
    O_COMMENT
FROM {{ ref("SOURCE_LOCATION", "ORDERS") }}
