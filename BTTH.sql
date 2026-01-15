create database BTTH;
use BTTH;
CREATE TABLE users (

    user_id INT AUTO_INCREMENT PRIMARY KEY,

    username VARCHAR(50) NOT NULL,

    total_posts INT DEFAULT 0

);
CREATE TABLE posts (

    post_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT,

    content TEXT,

    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users(user_id)

);
INSERT INTO users (username, total_posts) VALUES ('nguyen_van_a', 0);

INSERT INTO users (username, total_posts) VALUES ('le_thi_b', 0);

DELIMITER //

CREATE PROCEDURE sp_create_post(
    IN p_user_id INT,
    IN p_content TEXT,
    OUT p_message VARCHAR(255)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION	
    BEGIN
        ROLLBACK;
        SET p_message = 'Co loi xay ra khi dang bai viet';
    END;

    -- 1. Validation (KHÔNG mở transaction)
    IF p_content IS NULL OR TRIM(p_content) = '' THEN
        SET p_message = 'Noi dung bai viet khong duoc rong';
    
    ELSE
        START TRANSACTION;

        -- 2. Insert bài viết
        INSERT INTO posts(user_id, content)
        VALUES (p_user_id, p_content);

        -- 3. Update tổng số bài viết
        UPDATE users
        SET total_posts = total_posts + 1
        WHERE user_id = p_user_id;

        COMMIT;
        SET p_message = 'Dang bai viet thanh cong';
    END IF;
END//

DELIMITER ;
CALL sp_create_post(1, '', @msg);
SELECT @msg;


