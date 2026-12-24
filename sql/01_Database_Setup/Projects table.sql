USE TechNova_Analytics;
GO

SELECT DB_NAME() AS Current_Database;

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME = 'Clients';
SELECT OBJECT_ID('dbo.Clients') AS Clients_Table_ID;


CREATE TABLE Projects
(
    Project_ID VARCHAR(10) PRIMARY KEY,

    Client_ID VARCHAR(10),

    Project_Name VARCHAR(150),

    Start_Date DATE,

    Planned_End_Date DATE,

    Actual_End_Date DATE,

    Project_Status VARCHAR(30),

    Budget_INR DECIMAL(15,2),

    Contract_Value_INR DECIMAL(15,2),

    FOREIGN KEY (Client_ID)
        REFERENCES Clients(Client_ID)
);
GO