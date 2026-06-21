INSERT INTO Restaurants
(restaurant_name,location,rating)
VALUES
('Dominos','Bangalore',4.5),
('KFC','Mysore',4.3),
('McDonalds','Shimoga',4.4),
('Pizza Hut','Hubli',4.2),
('Udupi Hotel','Bangalore',4.6);

INSERT INTO Customers
(customer_name,email,phone,city)
VALUES
('Rahul','rahul@gmail.com','9876543210','Bangalore'),
('Priya','priya@gmail.com','9876543211','Mysore'),
('Kiran','kiran@gmail.com','9876543212','Shimoga'),
('Anita','anita@gmail.com','9876543213','Bangalore'),
('Ravi','ravi@gmail.com','9876543214','Hubli');

INSERT INTO Menu_Items
(item_name,price,restaurant_id)
VALUES
('Veg Pizza',250,1),
('Chicken Burger',180,2),
('French Fries',120,3),
('Paneer Pizza',300,4),
('Masala Dosa',100,5);

INSERT INTO Delivery_Agents
(agent_name,phone,vehicle_no)
VALUES
('Ramesh','9999999991','KA01AB1234'),
('Suresh','9999999992','KA02CD5678'),
('Mahesh','9999999993','KA03EF9012');

INSERT INTO Orders
(customer_id,restaurant_id,agent_id,order_date,total_amount)
VALUES
(1,1,1,CURDATE(),250),
(2,2,2,CURDATE(),180),
(3,3,3,CURDATE(),120),
(4,5,1,CURDATE(),100),
(5,4,2,CURDATE(),300);

INSERT INTO Payments
(order_id,payment_date,amount,payment_mode)
VALUES
(1,CURDATE(),250,'UPI'),
(2,CURDATE(),180,'Card'),
(3,CURDATE(),120,'Cash'),
(4,CURDATE(),100,'UPI'),
(5,CURDATE(),300,'Card');