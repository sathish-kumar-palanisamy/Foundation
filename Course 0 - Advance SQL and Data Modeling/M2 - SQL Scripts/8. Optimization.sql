
USE dandes_db;
-- Run the Query

EXPLAIN SELECT * FROM myorders WHERE region = 'East';
-- '1', 'SIMPLE', 'myorders', NULL, 'ALL', NULL, NULL, NULL, NULL, '30', '10.00', 'Using where'

-- Create the index on region
CREATE INDEX idx_myorders_region ON myorders(region);

-- Run the Query
EXPLAIN SELECT * FROM myorders WHERE region = 'East';
-- '1', 'SIMPLE', 'myorders', NULL, 'ref', 'idx_myorders_region', 'idx_myorders_region', '82', 'const', '10', '100.00', NULL

EXPLAIN SELECT * FROM myorders WHERE order_id = 101;
-- '1', 'SIMPLE', 'myorders', NULL, 'const', 'PRIMARY', 'PRIMARY', '4', 'const', '1', '100.00', NULL

EXPLAIN SELECT * FROM myorders WHERE order_id BETWEEN 105 AND 110;
-- '1', 'SIMPLE', 'myorders', NULL, 'range', 'PRIMARY', 'PRIMARY', '4', NULL, '6', '100.00', 'Using where'


EXPLAIN SELECT *
FROM myorders
WHERE LOWER(region) = 'East';


