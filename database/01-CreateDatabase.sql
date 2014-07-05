/*
 * Marketing Campaign Analytics Warehouse
 * Project #46 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSRS
 * Created: 2013
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'MarketingDW')
BEGIN
    ALTER DATABASE MarketingDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE MarketingDW;
END
GO

CREATE DATABASE MarketingDW
ON PRIMARY
(
    NAME = 'MarketingDW_Data',
    FILENAME = 'C:\SQLData\MarketingDW_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'MarketingDW_Log',
    FILENAME = 'C:\SQLData\MarketingDW_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE MarketingDW SET RECOVERY SIMPLE;
ALTER DATABASE MarketingDW SET AUTO_UPDATE_STATISTICS ON;
GO

USE MarketingDW;
GO

PRINT 'Database MarketingDW created successfully';
PRINT 'Project: Marketing Campaign Analytics Warehouse';
PRINT 'Description: Campaign effectiveness measurement';
GO
