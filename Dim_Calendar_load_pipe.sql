USE db_bryan_8f873;
CREATE PIPELINE db_bryan_8f873.`Dim_Calendar_load_pipe`
AS LOAD DATA STAGE 'DIM_Calendar.csv'
BATCH_INTERVAL 45000
DISABLE OUT_OF_ORDER OPTIMIZATION
DISABLE OFFSETS METADATA GC
SKIP DUPLICATE KEY ERRORS -- SKIP ALL ERRORS can be used to skip all errors that can be tracked through "Monitor the pipeline for errors"
INTO TABLE `Dim_Calendar`
FIELDS TERMINATED BY ',' ENCLOSED BY '"' ESCAPED BY '\\' 
LINES TERMINATED BY '\r\n' STARTING BY '' 
IGNORE 1 LINES
FORMAT CSV
(
	`Dim_Calendar`.`DateKey`,
	`Dim_Calendar`.`Date`,
	`Dim_Calendar`.`Day`,
	`Dim_Calendar`.`Month`,
	`Dim_Calendar`.`MonthShort`,
	`Dim_Calendar`.`MonthNo`,
	`Dim_Calendar`.`Quarter`,
	`Dim_Calendar`.`Year`
);

START PIPELINE db_bryan_8f873.`Dim_Calendar_load_pipe`;