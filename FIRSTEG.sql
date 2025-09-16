
#1. Create a new database (optional; you can also use an existing one).
CREATE DATABASE IF NOT EXISTS my_shop;
USE my_shop;

#Create the users table
CREATE TABLE IF NOT EXISTS `Users` (
`id` INT NOT NULL AUTO_INCREMENT,
`name` VARCHAR(100) NOT NULL,
`email` VARCHAR(100) NOT NULL,
`city` VARCHAR(100) NOT NULL,
PRIMARY KEY (`id`)
);

#Insert data into users table>
INSERT INTO `Users` (`name`,`email`, `city`)
VALUES
('Alice', 'alice@example.com','New York'),
('Bob' , 'bob@example.com' , 'San Francisco') ,
('Charlie' , 'charlie@example.com' , 'London') ,

 #3. Create the Products table.
 CREATE TABLE IF NOT EXISTS `Products` (
`id` INT NOT NULL AUTO_INCREMENT,
`name` VARCHAR(100) NOT NULL,
`price` VARCHAR(10,2) NOT NULL,
PRIMARY KEY (`id`)
);

# Insert data into Products table
INSERT INTO `Products`(`name`,`price`)
VALUES
('T-shirt', 20.00),
('Hoodie', 35.00),
('Backpack', 50.00),
('Hat', 15.00),

#4. Create  the orders table
# For referemtial integrity, define foreign key referencing users and products tables.
CREATE TABLE IF NOT EXISTS `Orders` (
`id` INT NOT NULL AUTO_INCREMENT,
`user_id` INT NOT NULL,
`product_id` INT NOT NULL,
`quantity` INT NOT NULL,
PRIMARY KEY (`id`),
FOREIGN KEY (`user_id`) REFERENCES `Users` (`id`),
FOREIGN KEY (`product_id`) REFERENCES `Products` (`id`),
);

#Insert data into Orders table.
INSERT INTO `Orders` (`user_id` , `product_id` , `quantity`)
VALUES
(1, 1, 2),
(1, 3, 1),
(2, 1, 1),
(2, 2, 2),
(2, 4, 1),
(3, 3, 2),

#5. (Optional) validate the inserted records.

SELECT * FROM `Users` ;
SELECT * FROM `Products` ;
SELECT * FROM `Orders` ;


