-- Supporting class-discriminator checks. A CHECK cannot query another table.
-- These triggers ensure a MEMBER/ADMIN row matches its USER.user_type.
-- Creating every USER with exactly one child still needs a transaction/procedure
-- and write-access controls; FK/triggers alone CANNOT guarantee total specialization.
USE winx_btl2;
DELIMITER $$
CREATE TRIGGER trg_member_bi_type
BEFORE INSERT ON `MEMBER` FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM `USER` WHERE user_id = NEW.user_id AND user_type = 'MEMBER') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'MEMBER requires USER.user_type=MEMBER';
    END IF;
END$$

CREATE TRIGGER trg_member_bu_type
BEFORE UPDATE ON `MEMBER` FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM `USER` WHERE user_id = NEW.user_id AND user_type = 'MEMBER') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'MEMBER requires USER.user_type=MEMBER';
    END IF;
END$$

CREATE TRIGGER trg_admin_bi_type
BEFORE INSERT ON `ADMIN` FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM `USER` WHERE user_id = NEW.user_id AND user_type = 'ADMIN') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ADMIN requires USER.user_type=ADMIN';
    END IF;
END$$

CREATE TRIGGER trg_admin_bu_type
BEFORE UPDATE ON `ADMIN` FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM `USER` WHERE user_id = NEW.user_id AND user_type = 'ADMIN') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'ADMIN requires USER.user_type=ADMIN';
    END IF;
END$$

CREATE TRIGGER trg_user_bu_type
BEFORE UPDATE ON `USER` FOR EACH ROW
BEGIN
    IF NEW.user_type <> OLD.user_type THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cannot change USER.user_type directly';
    END IF;
END$$
DELIMITER ;
