USE db_bryan_8f873;

CREATE TABLE IF NOT EXISTS Dim_Customer (
  CustomerKey         INT PRIMARY KEY,       -- 11000
  `First Name`        VARCHAR(50),           -- Jon
  `Last Name`         VARCHAR(50),           -- Yang
  `Full Name`         VARCHAR(100),          -- Jon Yang
  Gender              VARCHAR(10),           -- Male
  `Date First Purchase` DATE,                -- 2018-01-19
  `Customer City`     VARCHAR(100)           -- Rockhampton
);
