SELECT table_name,
		table_rows,
        data_length/1024/1024 AS data_mb
FROM information_schema.tables
WHERE table_schema = "shoppingDB"
ORDER BY data_length DESC;

--

DESCRIBE table1;
DESCRIBE table2;

--

SELECT *
FROM table1
LIMIT 10;

SELECT *
FROM table2
LIMIT 10;

--

SELECT
  COUNT(*) AS n_rows,
  SUM(`Customer ID` IS NULL) AS nulls_in_col,
  COUNT(DISTINCT `Customer ID`) AS distinct_in_col
FROM table1;

SELECT
  COUNT(*) AS n_rows,
  SUM(`Customer ID` IS NULL) AS nulls_in_col,
  COUNT(DISTINCT `Customer ID`) AS distinct_in_col
FROM table2;

--

SELECT
  k.table_name,
  k.column_name,
  k.referenced_table_name,
  k.referenced_column_name
FROM information_schema.key_column_usage AS k
WHERE k.table_schema = 'shoppingDB'
  AND k.table_name IN ('table1', 'table2')
  AND k.referenced_table_name IS NOT NULL
ORDER BY k.table_name, k.column_name;


