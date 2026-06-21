CREATE DATABASE food_delivery;
USE food_delivery;

CREATE TABLE Customers(
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(50),
    email VARCHAR(50) UNIQUE,
    phone VARCHAR(15),
    city VARCHAR(30)
);

CREATE TABLE Restaurants(
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(50),
    location VARCHAR(50),
    rating DECIMAL(2,1)
);

CREATE TABLE Menu_Items(
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    item_name VARCHAR(50),
    price DECIMAL(10,2),
    restaurant_id INT,
    FOREIGN KEY (restaurant_id)
    REFERENCES Restaurants(restaurant_id)
);

CREATE TABLE Delivery_Agents(
    agent_id INT PRIMARY KEY AUTO_INCREMENT,
    agent_name VARCHAR(50),
    phone VARCHAR(15),
    vehicle_no VARCHAR(20)
);

CREATE TABLE Orders(
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    restaurant_id INT,
    agent_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),

    FOREIGN KEY(customer_id)
    REFERENCES Customers(customer_id),

    FOREIGN KEY(restaurant_id)
    REFERENCES Restaurants(restaurant_id),

    FOREIGN KEY(agent_id)
    REFERENCES Delivery_Agents(agent_id)
);

CREATE TABLE Payments(
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_date DATE,
    amount DECIMAL(10,2),
    payment_mode VARCHAR(20),

    FOREIGN KEY(order_id)
    REFERENCES Orders(order_id)
);