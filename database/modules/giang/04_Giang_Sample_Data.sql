-- SAMPLE DATA for Giang's module. Run after: all 6 Giang tables, GENRE,
-- and Hân's GENRE seed (at least 5 GENRE rows).
-- Local DEMO accounts only! Demo password for all rows: DemoPass@2026
-- The password_hash values are valid Argon2id hashes generated outside SQL.
-- The app's real authentication implementation must use the same password-hashing scheme,
-- or replace these hashes with hashes from its actual authentication library.
-- NO fixed user_id is assumed: cross-team code must resolve IDs by username.
-- Run exactly once on a clean database; do not INSERT duplicate usernames.
USE winx_btl2;
START TRANSACTION;

INSERT INTO `USER` (username,email,password_hash,last_name,first_name,user_type) VALUES
('giang_member_01','giang_member_01@example.test','$argon2id$v=19$m=65536,t=3,p=4$T1t+tyfxSEz81s8Okx+KUA$CNl2EUqofsRasnL1Le4MzuxCxbmdtMAwxqesR/KBLXM','Thanh Vien','Demo 1','MEMBER'),
('giang_member_02','giang_member_02@example.test','$argon2id$v=19$m=65536,t=3,p=4$T1t+tyfxSEz81s8Okx+KUA$CNl2EUqofsRasnL1Le4MzuxCxbmdtMAwxqesR/KBLXM','Thanh Vien','Demo 2','MEMBER'),
('giang_member_03','giang_member_03@example.test','$argon2id$v=19$m=65536,t=3,p=4$T1t+tyfxSEz81s8Okx+KUA$CNl2EUqofsRasnL1Le4MzuxCxbmdtMAwxqesR/KBLXM','Thanh Vien','Demo 3','MEMBER'),
('giang_member_04','giang_member_04@example.test','$argon2id$v=19$m=65536,t=3,p=4$T1t+tyfxSEz81s8Okx+KUA$CNl2EUqofsRasnL1Le4MzuxCxbmdtMAwxqesR/KBLXM','Thanh Vien','Demo 4','MEMBER'),
('giang_member_05','giang_member_05@example.test','$argon2id$v=19$m=65536,t=3,p=4$T1t+tyfxSEz81s8Okx+KUA$CNl2EUqofsRasnL1Le4MzuxCxbmdtMAwxqesR/KBLXM','Thanh Vien','Demo 5','MEMBER'),
('giang_admin_01','giang_admin_01@example.test','$argon2id$v=19$m=65536,t=3,p=4$T1t+tyfxSEz81s8Okx+KUA$CNl2EUqofsRasnL1Le4MzuxCxbmdtMAwxqesR/KBLXM','Quan Tri','Demo 1','ADMIN'),
('giang_admin_02','giang_admin_02@example.test','$argon2id$v=19$m=65536,t=3,p=4$T1t+tyfxSEz81s8Okx+KUA$CNl2EUqofsRasnL1Le4MzuxCxbmdtMAwxqesR/KBLXM','Quan Tri','Demo 2','ADMIN'),
('giang_admin_03','giang_admin_03@example.test','$argon2id$v=19$m=65536,t=3,p=4$T1t+tyfxSEz81s8Okx+KUA$CNl2EUqofsRasnL1Le4MzuxCxbmdtMAwxqesR/KBLXM','Quan Tri','Demo 3','ADMIN'),
('giang_admin_04','giang_admin_04@example.test','$argon2id$v=19$m=65536,t=3,p=4$T1t+tyfxSEz81s8Okx+KUA$CNl2EUqofsRasnL1Le4MzuxCxbmdtMAwxqesR/KBLXM','Quan Tri','Demo 4','ADMIN'),
('giang_admin_05','giang_admin_05@example.test','$argon2id$v=19$m=65536,t=3,p=4$T1t+tyfxSEz81s8Okx+KUA$CNl2EUqofsRasnL1Le4MzuxCxbmdtMAwxqesR/KBLXM','Quan Tri','Demo 5','ADMIN');

INSERT INTO `MEMBER` (user_id,birth_date,country,avatar_url,bio)
SELECT user_id, '2002-02-15', 'Vietnam', NULL, 'Demo profile 1'
FROM `USER` WHERE username = 'giang_member_01';
INSERT INTO `MEMBER` (user_id,birth_date,country,avatar_url,bio)
SELECT user_id, '2003-03-15', 'Vietnam', NULL, 'Demo profile 2'
FROM `USER` WHERE username = 'giang_member_02';
INSERT INTO `MEMBER` (user_id,birth_date,country,avatar_url,bio)
SELECT user_id, '2004-04-15', 'Vietnam', NULL, 'Demo profile 3'
FROM `USER` WHERE username = 'giang_member_03';
INSERT INTO `MEMBER` (user_id,birth_date,country,avatar_url,bio)
SELECT user_id, '2005-05-15', 'Vietnam', NULL, 'Demo profile 4'
FROM `USER` WHERE username = 'giang_member_04';
INSERT INTO `MEMBER` (user_id,birth_date,country,avatar_url,bio)
SELECT user_id, '2006-06-15', 'Vietnam', NULL, 'Demo profile 5'
FROM `USER` WHERE username = 'giang_member_05';

INSERT INTO `ADMIN` (user_id,admin_since,admin_level)
SELECT user_id, '2025-01-01', 'SUPER_ADMIN'
FROM `USER` WHERE username = 'giang_admin_01';
INSERT INTO `ADMIN` (user_id,admin_since,admin_level)
SELECT user_id, '2025-02-01', 'MODERATOR'
FROM `USER` WHERE username = 'giang_admin_02';
INSERT INTO `ADMIN` (user_id,admin_since,admin_level)
SELECT user_id, '2025-03-01', 'MODERATOR'
FROM `USER` WHERE username = 'giang_admin_03';
INSERT INTO `ADMIN` (user_id,admin_since,admin_level)
SELECT user_id, '2025-04-01', 'MODERATOR'
FROM `USER` WHERE username = 'giang_admin_04';
INSERT INTO `ADMIN` (user_id,admin_since,admin_level)
SELECT user_id, '2025-05-01', 'MODERATOR'
FROM `USER` WHERE username = 'giang_admin_05';

INSERT INTO `MEMBER_FOLLOW` (follower_id,followed_id)
SELECT a.user_id,b.user_id FROM `USER` a CROSS JOIN `USER` b
WHERE a.username='giang_member_01' AND b.username='giang_member_02';
INSERT INTO `MEMBER_FOLLOW` (follower_id,followed_id)
SELECT a.user_id,b.user_id FROM `USER` a CROSS JOIN `USER` b
WHERE a.username='giang_member_02' AND b.username='giang_member_03';
INSERT INTO `MEMBER_FOLLOW` (follower_id,followed_id)
SELECT a.user_id,b.user_id FROM `USER` a CROSS JOIN `USER` b
WHERE a.username='giang_member_03' AND b.username='giang_member_04';
INSERT INTO `MEMBER_FOLLOW` (follower_id,followed_id)
SELECT a.user_id,b.user_id FROM `USER` a CROSS JOIN `USER` b
WHERE a.username='giang_member_04' AND b.username='giang_member_05';
INSERT INTO `MEMBER_FOLLOW` (follower_id,followed_id)
SELECT a.user_id,b.user_id FROM `USER` a CROSS JOIN `USER` b
WHERE a.username='giang_member_05' AND b.username='giang_member_01';

INSERT INTO `RECOMMENDATION_PROFILE` (member_id,content_weight,user_weight)
SELECT user_id,0.700,0.300 FROM `USER`
WHERE username='giang_member_01';
INSERT INTO `RECOMMENDATION_PROFILE` (member_id,content_weight,user_weight)
SELECT user_id,0.600,0.400 FROM `USER`
WHERE username='giang_member_02';
INSERT INTO `RECOMMENDATION_PROFILE` (member_id,content_weight,user_weight)
SELECT user_id,0.500,0.500 FROM `USER`
WHERE username='giang_member_03';
INSERT INTO `RECOMMENDATION_PROFILE` (member_id,content_weight,user_weight)
SELECT user_id,0.800,0.200 FROM `USER`
WHERE username='giang_member_04';
INSERT INTO `RECOMMENDATION_PROFILE` (member_id,content_weight,user_weight)
SELECT user_id,0.400,0.600 FROM `USER`
WHERE username='giang_member_05';

-- The first 5 existing GENRE rows are used. No assumption about genre_id values.
-- Each of the 5 Giang demo members gets a different genre preference.
INSERT INTO `MEMBER_GENRE` (member_id,genre_id,preference_level)
SELECT u.user_id, g.genre_id, (6 - g.rn) AS preference_level
FROM (SELECT genre_id, ROW_NUMBER() OVER (ORDER BY genre_id) AS rn FROM `GENRE`) AS g
INNER JOIN `USER` AS u ON u.username = CONCAT('giang_member_0', g.rn)
WHERE g.rn BETWEEN 1 AND 5;

COMMIT;

SELECT 'Giang demo seed inserted' AS message;
