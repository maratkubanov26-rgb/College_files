CREATE TABLE cart_1 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item VARCHAR(100) NOT NULL
);

INSERT INTO cart_1 (item) VALUES
('Sugar'),
('Bread'),
('Juice'),
('Soda'),
('Flour');


CREATE TABLE cart_2 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    item VARCHAR(100) NOT NULL
);

INSERT INTO cart_2 (item) VALUES
('Sugar'),
('Bread'),
('Butter'),
('Cheese'),
('Fruit');





select 
	one.item, 
	two.item
from cart_1 as one
left join cart_2 as two
	on one.item = two.item

union

SELECT 
	one.item,
	two.item
from cart_1 as one
right join cart_2 two
	on one.item = two.item

	