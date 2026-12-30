

DROP EXTERNAL TABLE ActivityLog;
DROP EXTERNAL DATA SOURCE srcActivityLog;

CREATE MASTER KEY 
ENCRYPTION BY PASSWORD = 'bestTraining@1';


CREATE DATABASE SCOPED CREDENTIAL sasToken
WITH IDENTITY ='SHARED ACCESS SIGNATURE',
SECRET='sv=2026-02-06&ss=bf&srt=co&sp=rwdlacyx&se=2026-12-30T22:05:36Z&st=2026-12-30T13:50:36Z&spr=https&sig=Lpmku6KCENt38lz4RyEEECaZcN7KQAgDqNtIaPl6ClQ%3D'


CREATE EXTERNAL DATA SOURCE srcActivityLogParquet
WITH 
(
    LOCATION='https://akash152036.blob.core.windows.net/bronze/parquet_files',
    CREDENTIAL=sasToken
)

CREATE EXTERNAL FILE FORMAT parquetFileFormat WITH
(
    FORMAT_TYPE=PARQUET,
    DATA_COMPRESSION='org.apache.hadoop.io.compress.SnappyCodec'
)

CREATE EXTERNAL TABLE ActivityLogParquet
(
   [Correlationid] varchar(200),
   [Operationname] varchar(300),
   [Status] varchar(100),
   [Eventcategory] varchar(100),
   [Level] varchar(100),
   [Time] varchar(100),
   [Subscription] varchar(200),
   [Eventinitiatedby] varchar(1000),
   [Resourcetype] varchar(300),
   [Resourcegroup] varchar(1000),
   [Resource] varchar(2000))
WITH (
    LOCATION='/ActivityLog01.parquet',
    DATA_SOURCE=srcActivityLogParquet,
    FILE_FORMAT=parquetFileFormat
)

SELECT * FROM ActivityLogParquet;

---------------------------------------

DROP EXTERNAL TABLE ActivityLog;


CREATE EXTERNAL TABLE ActivityLogParquetColl
(
   [Correlationid] varchar(200),
   [Operationname] varchar(300),
   [Status] varchar(100),
   [Eventcategory] varchar(100),
   [Level] varchar(100),
   [Time] varchar(100),
   [Subscription] varchar(200),
   [Eventinitiatedby] varchar(1000),
   [Resourcetype] varchar(300),
   [Resourcegroup] varchar(1000),
   [Resource] varchar(2000))
WITH (
    LOCATION='/*.parquet',
    DATA_SOURCE=srcActivityLogParquet,
    FILE_FORMAT=parquetFileFormat
)

SELECT * FROM ActivityLogParquetColl;

SELECT COUNT(*) FROM ActivityLogParquetColl; -- 19326  12381

SELECT COUNT(*) FROM ActivityLogParquet;

