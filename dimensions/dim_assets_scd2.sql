-- SCD Type 2 dimension for assets
CREATE TABLE IF NOT EXISTS gold.dim_assets (
    asset_sk INT GENERATED ALWAYS AS IDENTITY,
    asset_id STRING,
    asset_type STRING,
    status STRING,
    effective_from TIMESTAMP,
    effective_to TIMESTAMP,
    is_current BOOLEAN
);


-- Initial load
INSERT INTO gold.dim_assets
SELECT
    NULL AS asset_sk,
    asset_id,
    asset_type,
    status,
    last_updated_timestamp AS effective_from,
    CAST('9999-12-31' AS TIMESTAMP) AS effective_to,
    TRUE AS is_current
FROM silver.stg_assets_incremental;


-- Close existing records where attribute changed
UPDATE gold.dim_assets tgt
SET
    effective_to = src.last_updated_timestamp,
    is_current = FALSE
FROM silver.stg_assets_incremental src
WHERE tgt.asset_id = src.asset_id
  AND tgt.is_current = TRUE
  AND (tgt.status <> src.status
       OR tgt.asset_type <> src.asset_type);


-- Insert new version of changed records

INSERT INTO gold.dim_assets
SELECT
    NULL AS asset_sk,
    src.asset_id,
    src.asset_type,
    src.status,
    src.last_updated_timestamp AS effective_from,
    CAST('9999-12-31' AS TIMESTAMP) AS effective_to,
    TRUE AS is_current
FROM silver.stg_assets_incremental src
LEFT JOIN gold.dim_assets tgt
  ON src.asset_id = tgt.asset_id
 AND tgt.is_current = TRUE
WHERE tgt.asset_id IS NULL
   OR tgt.status <> src.status
   OR tgt.asset_type <> src.asset_type;
