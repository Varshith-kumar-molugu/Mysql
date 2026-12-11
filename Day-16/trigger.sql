-- trigger--
create database instagram_demo;
drop database instagram_demo;

use instagram_demo;

create table users (
    user_id int primary key auto_increment,
    name varchar(100)
);

create table posts (
    post_id int primary key auto_increment,
    user_id int,
    caption varchar(255),
    likes int default 0
);


create table post_history (
    history_id int primary key auto_increment,
    post_id int,
    old_captain varchar(255),
    new_caption varchar(255),
    changed_at timestamp default current_timestamp
);

create table deleted_likes (
	like_id int,
    user_id int,
    post_id int,
    deleted_at timestamp default current_timestamp
);

insert into users (name)
values
('Rahul'),
('priya'),
('arun');

insert into posts (user_id, caption, likes)
values
(1, 'my first post', 0),
(2, 'my travel photo', 0),
(3, 'my new bike', 0);


DELIMITER //

CREATE TRIGGER after_like
AFTER INSERT ON post_likes
FOR EACH ROW
BEGIN
    UPDATE posts
    SET likes = likes + 1
    WHERE post_id = NEW.post_id;
END //

DELIMITER ;

INSERT INTO post_likes(user_id, post_id)
VALUES (2, 1);

SELECT * FROM posts;

DELIMITER //

CREATE TRIGGER after_unlike
AFTER DELETE ON post_likes
FOR EACH ROW
BEGIN
    UPDATE posts
    SET likes = likes - 1
    WHERE post_id = OLD.post_id;
END //

DELIMITER ;

-- Check before deleting
SELECT * FROM posts;
SELECT * FROM post_likes;

DELETE FROM post_likes
WHERE like_id = 1;

-- Check after deleting
SELECT * FROM posts;
SELECT * FROM post_likes;