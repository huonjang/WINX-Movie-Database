-- Giang core tables - run after 00_Database.sql, before dependent team tables.
USE winx_btl2;

CREATE TABLE `USER` (
    user_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(254) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    first_name VARCHAR(80) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    account_status VARCHAR(12) NOT NULL DEFAULT 'ACTIVE',
    user_type VARCHAR(10) NOT NULL,
    PRIMARY KEY (user_id),
    UNIQUE KEY uq_user_username (username),
    UNIQUE KEY uq_user_email (email),
    CONSTRAINT ck_user_account_status CHECK (account_status IN ('ACTIVE','LOCKED')),
    CONSTRAINT ck_user_user_type CHECK (user_type IN ('MEMBER','ADMIN'))
) ENGINE=InnoDB;

CREATE TABLE `MEMBER` (
    user_id BIGINT UNSIGNED NOT NULL,
    birth_date DATE NOT NULL,
    country VARCHAR(80) NULL,
    avatar_url VARCHAR(500) NULL,
    bio TEXT NULL,
    PRIMARY KEY (user_id),
    CONSTRAINT fk_member_user FOREIGN KEY (user_id)
        REFERENCES `USER`(user_id) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE `ADMIN` (
    user_id BIGINT UNSIGNED NOT NULL,
    admin_since DATE NOT NULL,
    admin_level VARCHAR(20) NOT NULL DEFAULT 'MODERATOR',
    PRIMARY KEY (user_id),
    CONSTRAINT fk_admin_user FOREIGN KEY (user_id)
        REFERENCES `USER`(user_id) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_admin_level CHECK (admin_level IN ('MODERATOR','SUPER_ADMIN'))
) ENGINE=InnoDB;

CREATE TABLE `MEMBER_FOLLOW` (
    follower_id BIGINT UNSIGNED NOT NULL,
    followed_id BIGINT UNSIGNED NOT NULL,
    followed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (follower_id, followed_id),
    CONSTRAINT fk_member_follow_follower FOREIGN KEY (follower_id)
        REFERENCES `MEMBER`(user_id) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_member_follow_followed FOREIGN KEY (followed_id)
        REFERENCES `MEMBER`(user_id) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_member_follow_no_self CHECK (follower_id <> followed_id)
) ENGINE=InnoDB;

CREATE TABLE `RECOMMENDATION_PROFILE` (
    profile_id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    member_id BIGINT UNSIGNED NOT NULL,
    content_weight DECIMAL(4,3) NOT NULL,
    user_weight DECIMAL(4,3) NOT NULL,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (profile_id),
    UNIQUE KEY uq_recommendation_profile_member (member_id),
    CONSTRAINT fk_recommendation_profile_member FOREIGN KEY (member_id)
        REFERENCES `MEMBER`(user_id) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_recommendation_profile_content_weight CHECK (content_weight BETWEEN 0 AND 1),
    CONSTRAINT ck_recommendation_profile_user_weight CHECK (user_weight BETWEEN 0 AND 1),
    CONSTRAINT ck_recommendation_profile_weight_sum CHECK (content_weight + user_weight = 1)
) ENGINE=InnoDB;
