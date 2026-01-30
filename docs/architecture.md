# Advanced Analytics Engineering Architecture

## Overview
This project demonstrates production-grade analytics engineering patterns including incremental ingestion, Slowly Changing Dimensions (Type 2), and data quality validation.

## Architecture Flow

Source Data (CSV / Tables)
        ↓
Bronze Layer (Raw, append-only)
        ↓
Silver Layer (Incremental, cleaned)
        ↓
Gold Layer (SCD Type 2 dimensions)
        ↓
Analytics & BI Consumption

## Key Components
- Incremental ingestion using watermark strategy
- SCD Type 2 dimension modeling for historical accuracy
- Data quality checks to ensure trust and consistency

## Design Goals
- Preserve historical changes
- Reduce unnecessary processing
- Prevent silent data quality issues
