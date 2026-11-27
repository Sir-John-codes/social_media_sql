CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(60),
    email VARCHAR(100),
    full_name VARCHAR(100)
	);
	SELECT * FROM users;SELECT * FROM users;
	ALTER TABLE users
	ADD COLUMN created_at TIMESTAMP;
	
	 CREATE TABLE posts (
    post_id SERIAL PRIMARY KEY,
    user_id INTEGER,
    content TEXT,
    created_at TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
SELECT * FROM posts;

CREATE TABLE comments (
    comment_id SERIAL PRIMARY KEY,
    post_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(post_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
SELECT * FROM comments;

CREATE TABLE likes (
    like_id SERIAL PRIMARY KEY,
    post_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    created_at TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES posts(post_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    UNIQUE (post_id, user_id)
);
SELECT * FROM likes;

INSERT INTO users (username, email, full_name, created_at)
VALUES
    ('amina_k', 'amina@example.com', 'Amina Kamau', CURRENT_TIMESTAMP),
    ('brian_o', 'brian@example.com', 'Brian Otieno', CURRENT_TIMESTAMP),
    ('faith_w', 'faith@example.com', 'Faith Wanjiku', CURRENT_TIMESTAMP),
    ('kevin_m', 'kevin@example.com', 'Kevin Mwangi', CURRENT_TIMESTAMP),
    ('linda_a', 'linda@example.com', 'Linda Achieng', CURRENT_TIMESTAMP),
    ('peter_n', 'peter@example.com', 'Peter Njoroge', CURRENT_TIMESTAMP),
    ('sarah_c', 'sarah@example.com', 'Sarah Chebet', CURRENT_TIMESTAMP),
    ('david_k', 'david@example.com', 'David Kiptoo', CURRENT_TIMESTAMP)
RETURNING user_id, username, email, full_name, created_at;

INSERT INTO posts (user_id, content, created_at)
VALUES
    (1, 'I finished my first PostgreSQL assignment today.', CURRENT_TIMESTAMP),
    (2, 'I am looking for a good book to read this weekend.', CURRENT_TIMESTAMP),
    (3, 'I took some photos in Karura Forest this morning.', CURRENT_TIMESTAMP),
    (4, 'I am practicing JavaScript functions this week.', CURRENT_TIMESTAMP),
    (5, 'I tried a new pilau recipe and it turned out well.', CURRENT_TIMESTAMP),
    (6, 'Our study group meets on Saturday morning.', CURRENT_TIMESTAMP),
    (7, 'I finally published my portfolio website.', CURRENT_TIMESTAMP),
    (8, 'I am planning a short hike next weekend.', CURRENT_TIMESTAMP)

SELECT * FROM posts;

INSERT INTO comments (post_id, user_id, content, created_at)
VALUES
    (1, 2, 'Well done! Which part did you find hardest?', CURRENT_TIMESTAMP),
    (1, 3, 'I just finished mine too.', CURRENT_TIMESTAMP),
    (2, 4, 'Try reading The River Between.', CURRENT_TIMESTAMP),
    (3, 5, 'Which trail did you take?', CURRENT_TIMESTAMP),
    (4, 6, 'Have you tried writing a calculator with functions?', CURRENT_TIMESTAMP),
    (5, 7, 'Could you share the recipe?', CURRENT_TIMESTAMP),
    (6, 8, 'What time should we arrive?', CURRENT_TIMESTAMP),
    (7, 1, 'I like how you organized your projects.', CURRENT_TIMESTAMP),
    (8, 2, 'Where are you planning to hike?', CURRENT_TIMESTAMP),
    (8, 5, 'I would love to join if there is room.', CURRENT_TIMESTAMP)
	
SELECT * FROM comments;

INSERT INTO likes (post_id, user_id, created_at)
VALUES
    (1, 2, CURRENT_TIMESTAMP),
    (1, 3, CURRENT_TIMESTAMP),
    (1, 5, CURRENT_TIMESTAMP),
    (2, 4, CURRENT_TIMESTAMP),
    (3, 5, CURRENT_TIMESTAMP),
    (3, 7, CURRENT_TIMESTAMP),
    (4, 6, CURRENT_TIMESTAMP),
    (5, 7, CURRENT_TIMESTAMP),
    (6, 8, CURRENT_TIMESTAMP),
    (7, 1, CURRENT_TIMESTAMP),
    (7, 4, CURRENT_TIMESTAMP),
    (8, 2, CURRENT_TIMESTAMP)
	
SELECT * FROM likes;