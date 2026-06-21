DELIMITER //

CREATE PROCEDURE PlaceFoodOrder(
IN cid INT,
IN rid INT,
IN aid INT,
IN amount DECIMAL(10,2)
)
BEGIN

INSERT INTO Orders
(customer_id,restaurant_id,agent_id,
order_date,total_amount)
VALUES
(cid,rid,aid,CURDATE(),amount);

END //

CREATE PROCEDURE AssignAgent(
IN oid INT,
IN aid INT
)
BEGIN

UPDATE Orders
SET agent_id = aid
WHERE order_id = oid;

END //

DELIMITER ;