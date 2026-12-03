/* =====================================================
   Task 5(a): Daily Compliance Trend
   Expected: 28 rows
===================================================== */

SELECT
    order_date,

    COUNT(delivery_minutes) AS delivered_orders,

    ROUND(
        SUM(within_sla) * 100.0 /
        COUNT(delivery_minutes),
    2) AS compliance_pct

FROM orders

WHERE delivery_minutes IS NOT NULL

GROUP BY order_date

ORDER BY order_date;

/* =====================================================
   First 7 Days
   Expected: 80.97
===================================================== */

SELECT
    ROUND(
        SUM(within_sla) * 100.0 /
        COUNT(delivery_minutes),
    2) AS first_7_days_pct

FROM orders

WHERE delivery_minutes IS NOT NULL
  AND order_date BETWEEN '2026-10-05' AND '2026-10-11';

  /* =====================================================
   Last 7 Days
   Expected: 76.14
===================================================== */

SELECT
    ROUND(
        SUM(within_sla) * 100.0 /
        COUNT(delivery_minutes),
    2) AS last_7_days_pct

FROM orders

WHERE delivery_minutes IS NOT NULL
  AND order_date BETWEEN '2026-10-26' AND '2026-11-01';