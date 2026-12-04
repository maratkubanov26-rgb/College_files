use puzzles;

CREATE TABLE IF NOT EXISTS CustomerOrders (
    CustomerID INT NOT NULL,
    OrderID INT PRIMARY KEY,
    DeliveryState CHAR(2) NOT NULL,
    Amount DECIMAL(10, 2) NOT NULL
);

INSERT INTO CustomerOrders (CustomerID, OrderID, DeliveryState, Amount)
VALUES
(1001, 1, 'CA', 340.00),
(1001, 2, 'TX', 950.00),
(1001, 3, 'TX', 670.00),
(1001, 4, 'TX', 860.00),
(2002, 5, 'WA', 320.00),
(3003, 6, 'CA', 650.00),
(3003, 7, 'CA', 830.00),
(4004, 8, 'TX', 120.00);

select *
from CustomerOrders co
where CustomerID in (
			 select CustomerID
			 from CustomerOrders
			 where DeliveryState = 'CA'
		)
and co.DeliveryState = 'TX'

			 
			 