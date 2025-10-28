CREATE TABLE IF NOT EXISTS Dim_Calendar (
  DateKey        INT PRIMARY KEY,          
  `Date`         DATE,                     
  `Day`          VARCHAR(20),              
  `Month`        VARCHAR(20),              
  MonthShort     VARCHAR(3),               
  MonthNo        TINYINT,                  
  Quarter        TINYINT,                  
  `Year`         SMALLINT                  
);

