# SuperMarket Sales Analytics — SQL & Excel Dashboard

An end-to-end retail data analytics project integrating a **PostgreSQL** database (`35` analytical SQL queries and a production `VIEW`) with an interactive **Microsoft Excel** dashboard covering **1,001 retail transactions** across **Alex, Cairo, and Giza** branches.

<img width="1507" height="807" alt="dashboard_preview png (2)" src="https://github.com/user-attachments/assets/d33b2ef9-9c7a-4a6e-96ae-581fb6f111cb" />

## Key Features & Technical Workflow
- **PostgreSQL Analysis (`supermarket_sql_analysis.sql`):** Wrote 35 business queries analyzing branch revenue, product line performance, customer segments (*Member* vs. *Normal*), payment methods (*Cash*, *Credit card*, *Ewallet*), and monthly sales trends.
- **Dynamic Database `VIEW`:** Built a clean analytical `VIEW` to aggregate and structure raw transactional records for seamless BI reporting.
- **Live SQL-to-Excel Pipeline:** Connected Excel directly to the PostgreSQL `VIEW` so all KPI cards and charts update automatically via **Data → Refresh All** when new records are inserted into the database.
- **Interactive Excel Dashboard:** Designed executive KPI cards (*Total Transactions*, *Total Sales*, *Average Sales*), PivotCharts, and Slicers for multi-dimensional filtering.

## Repository Structure
- `supermarket_sql_analysis.sql` — 35 analytical SQL queries and the `CREATE VIEW` definition.
- `Mega_Savdo_Dashboard.xlsx` — Interactive Excel workbook containing PivotTables, PivotCharts, and Slicers.

## Live SQL-to-Excel Pipeline Demo
https://github.com/ruzimuroddusmurodov0-web/mega-savdo-excel-dashboard/releases/download/v1.0/live_video.mp4

[▶ Watch Live SQL-to-Excel Pipeline Demo (28.9 MB)](https://github.com/ruzimuroddusmurodov0-web/mega-savdo-excel-dashboard/releases/download/v1.0/live_video.mp4)









