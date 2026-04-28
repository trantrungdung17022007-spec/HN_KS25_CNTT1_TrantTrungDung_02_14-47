DROP DATABASE IF exiSTS db_a;
CREATE DATABASE db_a;
USE db_a;

CREATE TABLE Users (
    user_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    account_type VARCHAR(50),
    join_date DATE
);

CREATE TABLE Auction_Items (
    item_id VARCHAR(5) PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50),
    start_price DECIMAL(15,2),
    end_time DATETIME,
    status VARCHAR(20)
);

CREATE TABLE Bids (
    bid_id INT AUTO_INCREMENT PRIMARY KEY,
    item_id VARCHAR(5),
    user_id VARCHAR(5),
    bid_amount DECIMAL(15,2),
    bid_time DATETIME,
    
    FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    
    UNIQUE (item_id, user_id),
    CHECK (bid_amount > 0)
);

CREATE TABLE Winners (
    winner_id INT AUTO_INCREMENT PRIMARY KEY,
    item_id VARCHAR(5) UNIQUE,
    user_id VARCHAR(5),
    final_price DECIMAL(15,2),
    win_date DATE,
    
    FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

INSERT INTO Users VALUES
('U01','Nguyễn Anh Quân','quan.na@gmail.com','0912345678','Premium','2025-01-10'),
('U02','Trần Minh Tú','tu.tm@gmail.com','0987654321','Standard','2025-02-15'),
('U03','Lê Thu Thủy','thuy.lt@gmail.com','0978123456','Premium','2025-03-20'),
('U04','Phạm Gia Bảo','bao.pg@gmail.com','0909876543','Standard','2025-04-12');

INSERT INTO Auction_Items VALUES
('I01','Rolex Datejust 1970','Jewelry',5000000,'2025-11-20 20:00:00','Active'),
('I02','Tranh sơn dầu Phố Cổ','Art',1500000,'2025-11-21 18:00:00','Active'),
('I03','Macbook Pro M3 Max','Tech',35000000,'2025-11-15 10:00:00','Closed'),
('I04','Rượu vang đỏ 1990','Collectible',1000000,'2025-12-05 21:00:00','Active');

INSERT INTO Bids (item_id,user_id,bid_amount,bid_time) VALUES
('I01','U01',5500000,'2025-11-10 09:00:00'),
('I02','U02',1600000,'2025-11-10 10:30:00'),
('I01','U03',6000000,'2025-11-11 14:00:00'),
('I03','U04',36000000,'2025-11-12 08:00:00'),
('I02','U01',1750000,'2025-11-12 15:20:00');

UPDATE Auction_Items
SET start_price = start_price * 1.15
WHERE item_id = 'I01';

UPDATE Users
SET account_type = 'VIP'
WHERE user_id = 'U02';

DELETE FROM Bids
WHERE bid_amount < 1500000;

ALTER TABLE Auction_Items
MODIFY status VARCHAR(20) DEFAULT 'Active';

ALTER TABLE Users
ADD location VARCHAR(100);

SELECT * FROM Auction_Items
WHERE category IN ('Tech','Jewelry');

SELECT full_name, email
FROM Users
WHERE email LIKE '%@gmail.com';

SELECT item_id,item_name,end_time
FROM Auction_Items
ORDER BY end_time ASC;

SELECT * FROM Auction_Items
ORDER BY start_price DESC
LIMIT 3;

SELECT item_name, category
FROM Auction_Items
LIMIT 2 OFFSET 1;

UPDATE Auction_Items
SET start_price = start_price * 0.9
WHERE HOUR(end_time) < 12;

SELECT UPPER(full_name) FROM Users;

DELETE FROM Auction_Items
WHERE status = 'Canceled';

SELECT b.bid_id, u.full_name, a.item_name, b.bid_amount
FROM Bids b
JOIN Users u ON b.user_id = u.user_id
JOIN Auction_Items a ON b.item_id = a.item_id
WHERE a.status = 'Active';

SELECT a.item_name, COUNT(b.bid_id) AS total_bids
FROM Auction_Items a
LEFT JOIN Bids b ON a.item_id = b.item_id
GROUP BY a.item_id;

SELECT item_id, SUM(bid_amount) AS total
FROM Bids
GROUP BY item_id;

SELECT user_id, COUNT(item_id) AS total_items
FROM Bids
GROUP BY user_id
HAVING COUNT(item_id) >= 2;

SELECT *
FROM Bids
WHERE bid_amount < (SELECT AVG(bid_amount) FROM Bids);

SELECT u.full_name, u.account_type
FROM Users u
JOIN Bids b ON u.user_id = b.user_id
JOIN Auction_Items a ON b.item_id = a.item_id
WHERE a.item_name = 'Rolex Datejust 1970';

SELECT *
FROM Auction_Items
WHERE MONTH(end_time) = 11 AND YEAR(end_time) = 2025;

SELECT b.*
FROM Bids b
JOIN (
    SELECT item_id, MAX(bid_amount) AS max_bid
    FROM Bids
    GROUP BY item_id
) x 
ON b.item_id = x.item_id AND b.bid_amount = x.max_bid;