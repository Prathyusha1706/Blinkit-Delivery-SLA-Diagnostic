-- SQLite
SELECT COUNT(*) FROM dark_stores;

SELECT COUNT(*) FROM hour_bands;

SELECT COUNT(*) FROM orders;

SELECT status, COUNT(*)
FROM orders
GROUP BY status;