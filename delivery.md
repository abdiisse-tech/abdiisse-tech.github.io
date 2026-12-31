# Delivery reliability | Somalia distribution case study
[Launch the interactive report](https://abdiisse-tech.github.io/delivery.html)

**Simulated data • 12,000 orders • 6 destinations • 5 fictional suppliers**

A distribution team needs to decide where to investigate missed deliveries. A shipment counts as on time and in full (OTIF) only when it arrives no later than promised and includes the entire order. Each row represents one completed order. The reporting year follows the promised date, so early and late deliveries can cross the year boundary.

## Reproduce
- Open delivery.html locally. Select a city to switch the comparison from cities to suppliers.
- Power BI Desktop → Get Data → JSON → orders.json. If the result is a list, use To Table and expand the records without a column prefix. Name the query orders. Apply the types and measures in PowerBI.dax.txt.
- SQL Server: open SQL_Server.sql, change the path, and run in a practice database with OPENJSON support. If the server cannot access your folder, use SQLite instead.
- SQLite: open delivery.sqlite and run analysis.sql. The database and JSON contain identical rows. The HTML uses month × city × supplier totals. For any single selection, divide total successful orders by total orders. Never average group percentages.

## Data dictionary
OrderID = unique integer. City = delivery destination. Vendor = simulated supplier. Due and Received = ISO calendar dates. Ordered and Delivered = units. FreightUSD = whole delivery cost per order in USD. No cancellations, pending orders, returns or split shipments are modeled.

## Reference results
9,790 of 12,000 orders met both conditions (81.6%). Of the 2,210 misses, 1,740 arrived late and 470 arrived on time but short. Total missing volume was 2,735 units. Baidoa recorded 1,409 successes in 2,047 orders (68.8%). Start with a supplier-by-month review in Baidoa before changing contracts. Route conditions, lead times and reasons for delays are absent, so this analysis cannot assign blame.

## Power BI project
Extract Delivery-PowerBI.zip. Open Delivery.pbip in Power BI Desktop with both adjacent folders intact. Refresh to load the 360 embedded month, city and supplier combinations. The report compares total and successful orders and includes supplier and city filters. PowerBI.dax.txt is a separate recipe for modeling the raw JSON at order level.

## Diagnostic review
Of 2,210 misses, 1,685 were late only, 470 were short only and 55 were both. Vendor B fell from 1,470 of 1,732 orders on time and in full in January–June (84.9%) to 1,205 of 1,848 in July–December (65.2%). Check the change within each destination and review dispatch records before changing contracts.
