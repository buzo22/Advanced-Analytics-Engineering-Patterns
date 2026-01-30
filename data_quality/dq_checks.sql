-- DATA QUALITY CHECKS FOR DIM_ASSETS (SCD TYPE 2)

-- 1. Null check for critical fields
SELECT *
FROM gold.dim_assets
WHERE asset_id IS NULL
   OR effective_from IS NULL
   OR effective_to IS NULL;

-- 2. Uniqueness check: only one current record per asset
SELECT
    asset_id,
    COUNT(*) AS current_record_count
FROM gold.dim_assets
WHERE is_current = TRUE
GROUP BY asset_id
HAVING COUNT(*) > 1;

-- 3. Validity check: effective_to must be after effective_from
SELECT *
FROM gold.dim_assets
WHERE effective_to <= effective_from;
