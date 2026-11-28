-- WINX BTL2 - MySQL 8.0.16+; recommended 8.4 LTS
-- Run once on a new local DB; do not DROP an existing group database.
CREATE DATABASE IF NOT EXISTS winx_btl2
  CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE winx_btl2;
SELECT VERSION() AS mysql_version, DATABASE() AS active_database, @@session.sql_mode AS sql_mode,
       @@session.time_zone AS session_time_zone;
-- All members should set DB connections to the same Asia/Ho_Chi_Minh business timezone.
SET time_zone = '+07:00';
