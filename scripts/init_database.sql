/*
=============================================================
Create Medallion Databases (Bronze, Silver, Gold) - MySQL
=============================================================
Script Purpose:
    This script Drops and recreates the 'bronze', 'silver', and 'gold' schemas/databases.

WARNING:
    Running this script permanently deletes all data in these databases if it exist.
    All data in the database will be permanently deleted.
    Proceed with caution and ensure you have proper backup before running this script.
*/

-- Drop existing layers if they exist
DROP DATABASE IF EXISTS bronze;
DROP DATABASE IF EXISTS silver;
DROP DATABASE IF EXISTS gold;

-- Create Medallion layers
CREATE DATABASE dw_bronze;
CREATE DATABASE dw_silver;
CREATE DATABASE dw_gold;
