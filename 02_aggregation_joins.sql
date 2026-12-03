/* =====================================================
   3(a) Overall Compliance (<= 10 minutes)
   Expected: 79.01
===================================================== */

SELECT
    ROUND(
        SUM(within_sla) * 100.0 /
        COUNT(delivery_minutes),
    2) AS overall_compliance_pct
FROM orders;


/* =====================================================
   3(a) Compliance if rule were < 10 minutes
   Expected: 57.75
===================================================== */

SELECT
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(delivery_minutes) FROM orders),
    2) AS strict_under_10_pct
FROM orders
WHERE delivery_minutes < 10;


/* =====================================================
   3(b) Compliance by City
   Expected:
   Mumbai     79.89
   Bengaluru  78.14
===================================================== */

SELECT
    d.city,
    COUNT(o.delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(o.within_sla) * 100.0 /
        COUNT(o.delivery_minutes),
    2) AS compliance_pct
FROM orders o
INNER JOIN dark_stores d
    ON o.store_id = d.store_id
WHERE o.delivery_minutes IS NOT NULL
GROUP BY d.city
ORDER BY compliance_pct DESC;


/* =====================================================
   3(b) Compliance by Cluster
===================================================== */

SELECT
    d.cluster,
    COUNT(o.delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(o.within_sla) * 100.0 /
        COUNT(o.delivery_minutes),
    2) AS compliance_pct
FROM orders o
INNER JOIN dark_stores d
    ON o.store_id = d.store_id
WHERE o.delivery_minutes IS NOT NULL
GROUP BY d.cluster
ORDER BY compliance_pct ASC;


/* =====================================================
   3(c) Compliance by Hour Band
   Evening = lowest (69.17)
   Morning = highest (89.92)
===================================================== */

SELECT
    h.band,
    COUNT(o.delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(o.within_sla) * 100.0 /
        COUNT(o.delivery_minutes),
    2) AS compliance_pct
FROM orders o
INNER JOIN hour_bands h
    ON STRFTIME('%H', o.order_ts) = h.hour_text
WHERE o.delivery_minutes IS NOT NULL
GROUP BY h.band
ORDER BY compliance_pct ASC;


/* =====================================================
   3(d) Compliance by Category
   HAVING > 1000 delivered orders
===================================================== */

SELECT
    category,
    COUNT(delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(within_sla) * 100.0 /
        COUNT(delivery_minutes),
    2) AS compliance_pct
FROM orders
WHERE delivery_minutes IS NOT NULL
GROUP BY category
HAVING COUNT(delivery_minutes) > 1000
ORDER BY compliance_pct ASC;


/* =====================================================
   3(e) LEFT JOIN
   Expected first row:
   Powai Annex (not yet live) = 0
===================================================== */

SELECT
    d.store_id,
    d.store_name,
    d.city,
    d.cluster,
    COUNT(o.order_id) AS orders_handled
FROM dark_stores d
LEFT JOIN orders o
    ON d.store_id = o.store_id
GROUP BY
    d.store_id,
    d.store_name,
    d.city,
    d.cluster
ORDER BY orders_handled ASC,
         d.store_id ASC;