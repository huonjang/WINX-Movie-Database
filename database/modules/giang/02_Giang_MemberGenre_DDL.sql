-- Run ONLY after Han has created GENRE(genre_id BIGINT UNSIGNED PRIMARY KEY).
USE winx_btl2;
CREATE TABLE `MEMBER_GENRE` (
    member_id BIGINT UNSIGNED NOT NULL,
    genre_id BIGINT UNSIGNED NOT NULL,
    preference_level TINYINT UNSIGNED NOT NULL,
    PRIMARY KEY (member_id, genre_id),
    CONSTRAINT fk_member_genre_member FOREIGN KEY (member_id)
        REFERENCES `MEMBER`(user_id) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT fk_member_genre_genre FOREIGN KEY (genre_id)
        REFERENCES `GENRE`(genre_id) ON DELETE RESTRICT ON UPDATE RESTRICT,
    CONSTRAINT ck_member_genre_preference CHECK (preference_level BETWEEN 1 AND 5)
) ENGINE=InnoDB;
