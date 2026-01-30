-- Incremental staging transformation

SELECT
    asset_id,
    asset_type,
    status,
    last_updated_timestamp
FROM bronze.assets_raw
WHERE last_updated_timestamp >
    (
        SELECT COALESCE(MAX(last_updated_timestamp), '1900-01-01')
        FROM silver.stg_assets
    );
