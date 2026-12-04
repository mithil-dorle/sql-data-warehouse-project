SELECT * FROM bronze.crm_cust_info;


-- cheak for Nulls or duplicate in primary key
-- Expected: No result

SELECT cst_id, count(*)
FROM bronze.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1 OR cst_id IS NULL;



-- check for unwanted spaces
-- Expections: No result

SELECT cst_lastname from bronze.crm_cust_info
WHERE cst_lastname != TRIM(cst_lastname)

-- Data Standardization and Consistency
SELECT DISTINCT cst_gndr FROM bronze.crm_cust_info

SELECT DISTINCT cst_material_status FROM bronze.crm_cust_info;


-- -------------------------------------------------------------------------

SELECT TOP(100) * FROM silver.crm_prd_info

-- cheak for Nulls or duplicate in primary key
-- Expected: No result

SELECT prd_id, count(*)
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1 OR prd_id IS NULL;



-- check for unwanted spaces
-- Expections: No result

SELECT prd_nm from bronze.crm_prd_info
WHERE prd_nm != TRIM(prd_nm)



-- check for negative cost
-- Expections: No result

SELECT prd_cost from bronze.crm_prd_info
WHERE prd_cost < 0 OR prd_cost IS NULL;


-- Data Standardization and Consistency
SELECT DISTINCT prd_line FROM bronze.crm_prd_info


-- ---------------------------------------------------------------

SELECT * FROM silver.crm_sales_details

-- check invalid dates
SELECT NULLIF(sls_order_dt,0) AS sls_order_dt
FROM silver.crm_sales_details
WHERE sls_order_dt <= 0
OR LEN(sls_order_dt) != 8
OR sls_order_dt > 20270101
OR sls_order_dt < 19900101

SELECT * FROM silver.crm_sales_details
WHERE sls_order_dt > sls_ship_dt OR sls_order_dt > sls_due_dt



-- Sales and quantity
-- all sales = quantity * Price
-- negative, zero, null are not allowed

SELECT DISTINCT 
sls_quantity, sls_sales, sls_price
FROM silver.crm_sales_details
WHERE sls_sales != sls_quantity * sls_price OR
sls_price IS NULL OR sls_quantity IS NULL OR sls_sales IS NULL
OR sls_price <= 0 OR sls_quantity <= 0 OR sls_sales <= 0
ORDER BY sls_sales, sls_quantity, sls_price


-- --------------------------------------------------------------------

-- identify out of range bdate

SELECT bdate FROM bronze.erp_cust_az12
WHERE bdate < '1924-01-01' OR bdate > GETDATE()

SELECT DISTINCT gen FROM bronze.erp_cust_az12





SELECT
DISTINCT cntry
FROM bronze.erp_loc_a101




SELECT * FROM bronze.erp_px_cat_g1v2

SELECT * FROm silver.crm_prd_info



