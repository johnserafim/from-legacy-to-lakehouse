-- Legacy (Oracle): monthly interval partitioning
CREATE TABLE folha (
  mat     NUMBER,
  empresa NUMBER,
  dt_ref  DATE,
  valor   NUMBER)
PARTITION BY RANGE (dt_ref)
INTERVAL (NUMTOYMINTERVAL(1, 'MONTH'))
(PARTITION p0 VALUES LESS THAN (DATE '2020-01-01'));

-- filter by mat: scans every partition
-- change the key: rebuild the table
