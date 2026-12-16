-- Reconcile mixed units
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.churns (id TEXT PRIMARY KEY, amount BIGINT, unit_name TEXT);

INSERT INTO unishop.churns VALUES ('FarmA', 2, 'L'), ('FarmB', 750, 'mL'), ('FarmC', 1, 'L');

SELECT unit_name, SUM(amount) AS subtotal
FROM unishop.churns
GROUP BY unit_name
ORDER BY unit_name;

SELECT SUM(CASE WHEN unit_name = 'L' THEN amount * 1000 ELSE amount END) AS ml
FROM unishop.churns;
