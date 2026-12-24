SELECT
    fk.name AS Foreign_Key_Name,
    OBJECT_NAME(fk.parent_object_id) AS Table_Name,
    OBJECT_NAME(fk.referenced_object_id) AS Referenced_Table
FROM sys.foreign_keys fk
WHERE fk.parent_object_id = OBJECT_ID('dbo.Projects');