# Incremental Ingestion Logic

## Objective
Process only new or updated records from the source system using a watermark strategy.

## Watermark Column
last_updated_timestamp

## Ingestion Strategy
1. Read the maximum last_updated_timestamp from the target table
2. Filter source records where source.last_updated_timestamp > watermark
3. Append new records to the Bronze layer
4. Update watermark only after successful load

## Benefits
- Reduced processing cost
- Faster pipeline execution
- Idempotent ingestion
