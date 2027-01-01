/* 
===============================================================
Stored Procedure : Load Bronze Layer (Source -> Bronze)
===============================================================
Script Purpose -> Load CRM and ERP source data to BRONZE Layer
Parameters -> None
Usage -> EXEC load.bronze_bronze;
*/

USE [DataWarehouse];
GO

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME;
	DECLARE @start_time_batch DATETIME, @end_time_batch DATETIME;
	BEGIN TRY
		SET @start_time_batch = GETDATE();

		PRINT '*******************************************'
		PRINT 'Loading Bronze Layer'
		PRINT '*******************************************'

		PRINT '*******************************************'
		PRINT 'Loading CRM Tables'
		PRINT '*******************************************'
		
		SET @start_time = GETDATE();

		PRINT '>>> Truncating Table : bronze.crm_cust_info'
		TRUNCATE TABLE bronze.crm_cust_info ;
		PRINT '>>> Inserting Data into Table : bronze.crm_cust_info';
		BULK INSERT bronze.crm_cust_info
		FROM 'C:\Study\Simplilearn\SQL\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\cust_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);

		SET @end_time = GETDATE();
		PRINT 'Load Duration : ' + CAST(DATEDIFF(second, @start_time, @end_time) AS VARCHAR) + ' seconds';
		PRINT'---------------'

		SET @start_time = GETDATE();

		PRINT '>>> Truncating Table : bronze.crm_prd_info'
		TRUNCATE TABLE bronze.crm_prd_info;

		PRINT '>>> Inserting Data into Table : bronze.crm_prd_info'
		BULK INSERT bronze.crm_prd_info
		FROM 'C:\Study\Simplilearn\SQL\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\prd_info.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);

		SET @end_time = GETDATE();
		PRINT 'Load Duration : ' + CAST(DATEDIFF(second, @start_time, @end_time) AS VARCHAR) + ' seconds';
		PRINT'---------------'

		SET @start_time = GETDATE();
		PRINT '>>> Truncating Table : bronze.crm_sales_details'
		TRUNCATE TABLE bronze.crm_sales_details;

		PRINT '>>> Inserting Data into Table : bronze.crm_sales_details'
		BULK INSERT bronze.crm_sales_details
		FROM 'C:\Study\Simplilearn\SQL\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_crm\sales_details.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'Load Duration : ' + CAST(DATEDIFF(second, @start_time, @end_time) AS VARCHAR) + ' seconds';
		PRINT'---------------'

		PRINT '*******************************************'
		PRINT 'Loading ERP Tables'
		PRINT '*******************************************'

		SET @end_time = GETDATE();
		PRINT '>>> Truncating Table : bronze.erp_cust_az12'
		TRUNCATE TABLE bronze.erp_cust_az12;
	
		PRINT '>>> Inserting Data into Table : bronze.erp_cust_az12'
		BULK INSERT bronze.erp_cust_az12
		FROM 'C:\Study\Simplilearn\SQL\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_erp\cust_az12.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);

		SET @end_time = GETDATE();
		PRINT 'Load Duration : ' + CAST(DATEDIFF(second, @start_time, @end_time) AS VARCHAR) + ' seconds';
		PRINT'---------------'

		SET @end_time = GETDATE();
		PRINT '>>> Truncating Table : bronze.erp_loc_a101'
		TRUNCATE TABLE bronze.erp_loc_a101;

		PRINT '>>> Inserting Data into Table : bronze.erp_loc_a101'
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Study\Simplilearn\SQL\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_erp\loc_a101.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'Load Duration : ' + CAST(DATEDIFF(second, @start_time, @end_time) AS VARCHAR) + ' seconds';
		PRINT'---------------'

		SET @end_time = GETDATE();
		PRINT '>>> Truncating Table : bronze.erp_px_cat_g1v2'
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;

		PRINT '>>> Inserting Data into Table : bronze.erp_px_cat_g1v2'
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\Study\Simplilearn\SQL\sql-data-warehouse-project\sql-data-warehouse-project\01_datasets\source_erp\px_cat_g1v2.csv'
		WITH (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'Load Duration : ' + CAST(DATEDIFF(second, @start_time, @end_time) AS VARCHAR) + ' seconds';
		PRINT'---------------'

		SET @end_time_batch = GETDATE();
		PRINT'--------------------------------------'
		PRINT 'BatchLoad Duration : ' + CAST(DATEDIFF(second, @start_time_batch, @end_time_batch) AS VARCHAR) + ' seconds';
		PRINT'--------------------------------------'
	END TRY
	BEGIN CATCH
		Print'============================================='
		Print'Error Occured during loading Bronze Layer'
		Print'Error Message ' + ERROR_MESSAGE();
		Print 'Error Number' + CAST(ERROR_NUMBER() AS NVARCHAR);
		Print 'Error Number' + CAST(ERROR_STATE() AS NVARCHAR);
		Print'============================================='

	END CATCH
END
