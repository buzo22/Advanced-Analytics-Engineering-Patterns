# Design Decisions

## Why Incremental Loads?
Full reloads are inefficient and expensive at scale. Incremental ingestion reduces compute cost and improves pipeline reliability.

## Why SCD Type 2?
Operational attributes change over time. SCD Type 2 preserves history and enables accurate point-in-time analysis.

## Why Data Quality Checks?
Data issues silently corrupt analytics. Explicit checks prevent incorrect insights and increase stakeholder trust.

## Trade-offs Considered
- Increased complexity vs historical accuracy
- Storage cost vs analytical correctness
