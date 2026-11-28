-- OPTIONAL supporting procedures for USER total specialization in WINX schema.
-- NOT intended to replace Tuyền's three CRUD procedures required in part 2.1.
-- A transaction guarantees USER + child row (+ MEMBER profile) are created atomically.
USE winx_btl2;
DELIMITER $$
CREATE PROCEDURE sp_CreateMemberAccount(
    IN p_username VARCHAR(50),
    IN p_email VARCHAR(254),
    IN p_password_hash VARCHAR(255),
    IN p_last_name VARCHAR(80),
    IN p_first_name VARCHAR(80),
    IN p_birth_date DATE,
    IN p_country VARCHAR(80),
    IN p_content_weight DECIMAL(4,3)
)
BEGIN
    DECLARE v_user_id BIGINT UNSIGNED;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_username IS NULL OR TRIM(p_username)='' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='username cannot be blank';
    END IF;
    IF p_email IS NULL OR TRIM(p_email)='' OR p_email NOT LIKE '%_@_%._%' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='email format is invalid';
    END IF;
    IF p_password_hash IS NULL OR TRIM(p_password_hash)='' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='password_hash is required';
    END IF;
    IF p_last_name IS NULL OR TRIM(p_last_name)='' OR p_first_name IS NULL OR TRIM(p_first_name)='' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='first_name and last_name are required';
    END IF;
    IF p_birth_date IS NULL OR p_birth_date > CURRENT_DATE() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='birth_date must not be in the future';
    END IF;
    IF p_content_weight IS NULL OR p_content_weight < 0 OR p_content_weight > 1 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='content_weight must be in [0,1]';
    END IF;

    START TRANSACTION;
    INSERT INTO `USER`(username,email,password_hash,last_name,first_name,user_type)
    VALUES (p_username,p_email,p_password_hash,p_last_name,p_first_name,'MEMBER');
    SET v_user_id = LAST_INSERT_ID();
    INSERT INTO `MEMBER`(user_id,birth_date,country)
    VALUES (v_user_id,p_birth_date,p_country);
    INSERT INTO `RECOMMENDATION_PROFILE`(member_id,content_weight,user_weight)
    VALUES (v_user_id,p_content_weight,1-p_content_weight);
    COMMIT;
    SELECT v_user_id AS new_member_id;
END$$

CREATE PROCEDURE sp_CreateAdminAccount(
    IN p_username VARCHAR(50),
    IN p_email VARCHAR(254),
    IN p_password_hash VARCHAR(255),
    IN p_last_name VARCHAR(80),
    IN p_first_name VARCHAR(80),
    IN p_admin_since DATE,
    IN p_admin_level VARCHAR(20)
)
BEGIN
    DECLARE v_user_id BIGINT UNSIGNED;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_username IS NULL OR TRIM(p_username)='' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='username cannot be blank';
    END IF;
    IF p_email IS NULL OR TRIM(p_email)='' OR p_email NOT LIKE '%_@_%._%' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='email format is invalid';
    END IF;
    IF p_password_hash IS NULL OR TRIM(p_password_hash)='' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='password_hash is required';
    END IF;
    IF p_last_name IS NULL OR TRIM(p_last_name)='' OR p_first_name IS NULL OR TRIM(p_first_name)='' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='first_name and last_name are required';
    END IF;
    IF p_admin_since IS NULL OR p_admin_since > CURRENT_DATE() THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='admin_since must not be in the future';
    END IF;
    IF p_admin_level IS NULL OR p_admin_level NOT IN ('MODERATOR','SUPER_ADMIN') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='admin_level must be MODERATOR or SUPER_ADMIN';
    END IF;

    START TRANSACTION;
    INSERT INTO `USER`(username,email,password_hash,last_name,first_name,user_type)
    VALUES (p_username,p_email,p_password_hash,p_last_name,p_first_name,'ADMIN');
    SET v_user_id = LAST_INSERT_ID();
    INSERT INTO `ADMIN`(user_id,admin_since,admin_level)
    VALUES (v_user_id,p_admin_since,p_admin_level);
    COMMIT;
    SELECT v_user_id AS new_admin_id;
END$$
DELIMITER ;
