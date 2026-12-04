/*
==============================================================================================
Stored Procedure: Load Bronze Layer (soruce -> Bronze)
==============================================================================================
Script Purpose:
      This procedure will load the data into the 'bronze' schema from external CSV files.
      It perform following actions:
            - Truncate the 'bronze' tables before loading data.
            - use the 'BULK INSERT' command to load data from CSV files to bronze tables.

Parameters:
    None.
    This procedure does not accept paramertrs or returns any valus.

usage Example:
    EXEC bronze.load_bronze;
===============================================================================================
*/


CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	BEGIN TRY
		SET @batch_start_time = GETDATE();
		PRINT '=======================================================';
		PRINT 'Loading the Bronze layer';
		PRINT '=======================================================';

		PRINT '-------------------------------------------------------';
		PRINT 'Loading the CRM Tables';
		PRINT '-------------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT '>>Truncating the table: bronze.crm_cust_info';
		TRUNCATE TABLE bronze.crm_cust_info;

		PRINT '>>Inserting the data into: bronze.crm_cust_info';
		BULK INSERT bronze.crm_cust_info
		FROM 'E:/SQL/Project/data-warehouse/datasets/source_crm/cust_info.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds.';
		PRINT '--------------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT '>>Truncating the table: bronze.crm_prd_info';
		TRUNCATE TABLE bronze.crm_prd_info;

		PRINT '>>Inserting the data into: bronze.crm_prd_info';
		BULK INSERT bronze.crm_prd_info
		FROM 'E:/SQL/Project/data-warehouse/datasets/source_crm/prd_info.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds.';
		PRINT '--------------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT '>>Truncating the table: bronze.crm_sales_details';
		TRUNCATE TABLE bronze.crm_sales_details;

		PRINT '>>Inserting the data into: bronze.crm_sales_details';
		BULK INSERT bronze.crm_sales_details
		FROM 'E:/SQL/Project/data-warehouse/datasets/source_crm/sales_details.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds.';
		PRINT '--------------------------------------------------------';

	    PRINT ' ';
		PRINT '-------------------------------------------------------';
		PRINT 'Loading the ERP Tables';
		PRINT '-------------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT '>>Truncating the table: bronze.erp_cust_az12';
		TRUNCATE TABLE bronze.erp_cust_az12;

		PRINT '>>Inserting the data into: bronze.erp_cust_az12';
		BULK INSERT bronze.erp_cust_az12
		FROM 'E:/SQL/Project/data-warehouse/datasets/source_erp/CUST_AZ12.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds.';
		PRINT '--------------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT '>>Truncating the table: bronze.erp_loc_a101';
		TRUNCATE TABLE bronze.erp_loc_a101;

		PRINT '>>Inserting the data into: bronze.erp_loc_a101';
		BULK INSERT bronze.erp_loc_a101
		FROM 'E:/SQL/Project/data-warehouse/datasets/source_erp/LOC_A101.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds.';
		PRINT '--------------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT '>>Truncating the table: bronze.erp_px_cat_g1v2';
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;

		PRINT '>>Inserting the data into: bronze.erp_px_cat_g1v2';
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'E:/SQL/Project/data-warehouse/datasets/source_erp/PX_CAT_G1V2.csv'
		WITH(
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT 'Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds.';
		PRINT '--------------------------------------------------------';
		PRINT ' ';

		PRINT 'Loading Bronze layer is completed:'
		SET @batch_end_time = GETDATE();
		PRINT 'Loading time of Bronze Layer: ' + CAST(DATEDIFF(second, @batch_start_time, @batch_end_time) AS NVARCHAR) + 'seconds.';


	END TRY
	BEGIN CATCH
		PRINT '=============================================================='
		PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER'
		PRINT '--------------------------------------------------------------'
		PRINT 'Error Message: ' + ERROR_MESSAGE();
		PRINT 'Error Number: ' + CAST(ERROR_NUMBER() AS NVARCHAR);
		PRINT 'Error State: ' + ERROR_STATE();
		PRINT '=============================================================='
	END CATCH
END
