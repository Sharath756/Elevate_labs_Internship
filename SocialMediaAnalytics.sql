CREATE DATABASE SocialMediaDB;
USE SocialMediaDB;

		-- USERS TABLE --
CREATE Table Users(
user_id INT AUTO_INCREMENT PRIMARY KEY,
username VARCHAR(50) UNIQUE NOT NULL,
full_name VARCHAR(100),
email VARCHAR(100) UNIQUE NOT NULL,
password_hash VARCHAR(255) NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

     -- USER FOLLOWERS TABLE --
CREATE TABLE UserFollowers(
follower_id INT NOT NULL,
following_id INT NOT NULL,
followed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
PRIMARY KEY (follower_id, following_id),
FOREIGN KEY (follower_id) REFERENCES Users(user_id) ON DELETE CASCADE,
FOREIGN KEY (following_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

		-- POSTS TABLE --
CREATE TABLE Posts (
post_id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT NOT NULL,
content TEXT,
media_url VARCHAR(255),
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

		-- POST LIKES TABLE --
CREATE TABLE PostLikes(
user_id INT NOT NULL,
post_id INT NOT NULL,
liked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
PRIMARY KEY (user_id, post_id),
FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
FOREIGN KEY (post_id) REFERENCES Posts(post_id) ON DELETE CASCADE
);

		-- COMMENTS TABLE --
CREATE TABLE Comments (
    comment_id INT AUTO_INCREMENT PRIMARY KEY,
    post_id INT NOT NULL,
    user_id INT NOT NULL,
    comment_text TEXT NOT NULL,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES Posts(post_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

		-- HASHTAGS TABLE --
CREATE TABLE Hashtags (
    hashtag_id INT AUTO_INCREMENT PRIMARY KEY,
    tag VARCHAR(50) UNIQUE NOT NULL
);

		-- POST-HASHTAGS MAPPING TABLE --
CREATE TABLE PostHashtags (
    post_id INT NOT NULL,
    hashtag_id INT NOT NULL,
    PRIMARY KEY (post_id, hashtag_id),
    FOREIGN KEY (post_id) REFERENCES Posts(post_id) ON DELETE CASCADE,
    FOREIGN KEY (hashtag_id) REFERENCES Hashtags(hashtag_id) ON DELETE CASCADE
);


			-- DATA INSERTION --
INSERT INTO Users (username, full_name, email, password_hash) VALUES
 ('sharwari_v', 'Sharwari Varma', 'sharwari@example.com', 'hash123'),
 ('aditya_r', 'Aditya Reddy', 'aditya@example.com', 'hash123'),
 ('keerthana_k', 'Keerthana', 'keerthana@example.com', 'hash123'),
 ('harsha_v', 'Harsha Vardhan', 'harsha@example.com', 'hash123'),
 ('spandana_s', 'Spandana', 'spandana@example.com', 'hash123'),
 ('rohit_k', 'Rohit Kumar', 'rohit@example.com', 'hash123'),
 ('archana_r', 'Archana Reddy', 'archana@example.com', 'hash123'),
 ('sharath_c', 'Sharathchandra', 'sharath@example.com', 'hash123');
 
		-- FOLLOWERS INSERTION --
INSERT INTO UserFollowers (follower_id, following_id) VALUES
 (1, 2), 
 (2, 1), 
 (3, 4), 
 (4, 3), 
 (5, 1),
 (6, 2), 
 (7, 8), 
 (8, 7), 
 (2, 3), 
 (4, 6); 

		-- POSTS INSERION -- 
INSERT INTO Posts (user_id, content, media_url) VALUES
 (1, 'Beautiful morning vibes in Hyderabad!', NULL),
 (3, 'Learning SQL today… feeling motivated!', NULL),
 (4, 'Gym session done! Feeling strong.', NULL),
 (5, 'Visited Charminar today. Amazing experience!', 'charminar.jpg'),
 (2, 'Working on a new project! Feeling excited!', NULL),
 (7, 'Captured this sunset on my DSLR.', 'sunset_pic.jpg'),
 (8, 'Coffee + Coding = Perfect Day!', NULL);
 
		-- POST LIKES INSERTION --
INSERT INTO PostLikes (user_id, post_id) VALUES
 (2, 1), 
 (3, 1), 
 (4, 2), 
 (5, 2), 
 (1, 3), 
 (6, 4), 
 (8, 5), 
 (7, 6),
 (3, 7), 
 (1, 6); 
 
		-- COMMENTS INSERTION --
INSERT INTO Comments (post_id, user_id, comment_text) VALUES
 (1, 2, 'Lovely post!'),
 (1, 3, 'Hyderabad mornings are the best!'),
 (2, 4, 'Keep learning, keep growing!'),
 (3, 1, 'Great consistency!'),
 (4, 6, 'Charminar looks amazing!'),
 (5, 5, 'All the best for your project!'),
 (6, 8, 'Beautiful shot!'),
 (7, 7, 'Absolutely relatable!'),
 (7, 3, 'Coffee lovers unite!');
 
		-- HASHTAGS INSERTION --
INSERT INTO Hashtags (tag) VALUES
 ('hyderabad'),
 ('sunset'),
 ('sqllearning'),
 ('fitness'),
 ('charminar'),
 ('codinglife');
 
		-- POST- HASHTAG MAPPING --
INSERT INTO PostHashtags (post_id, hashtag_id) VALUES
 (1, 1),
 (4, 5),
 (3, 4),
 (2, 3), 
 (5, 6), 
 (6, 2); 

		-- JOINS --
        -- INNER JION --
SELECT 
    p.post_id,
    p.content,
    u.full_name
FROM posts p
INNER JOIN users u
    ON p.user_id = u.user_id;

		-- LEFT JOIN --
SELECT
    Users.username,
    Users.full_name,
    Posts.content,
    Posts.created_at
FROM Users
LEFT JOIN Posts
ON Users.user_id = Posts.user_id;

		-- RIGHT JOIN --
SELECT
    Users.username,
    Posts.content
FROM Users
RIGHT JOIN Posts
ON Users.user_id = Posts.user_id;

		-- FULL OUTER JOIN --
SELECT
    Users.user_id,
    Users.username,
    Posts.post_id,
    Posts.content
FROM Users
LEFT JOIN Posts
ON Users.user_id = Posts.user_id

UNION

SELECT
    Users.user_id,
    Users.username,
    Posts.post_id,
    Posts.content
FROM Users
RIGHT JOIN Posts
ON Users.user_id = Posts.user_id;

		-- CROSS JOIN --
SELECT
    Users.username,
    Posts.post_id,
    Posts.content
FROM Users
CROSS JOIN Posts;

		-- SELF JOIN --
SELECT
    A.username AS User1,
    B.username AS User2,
    A.created_at
FROM Users A
JOIN Users B
ON A.created_at = B.created_at
AND A.user_id <> B.user_id;


















