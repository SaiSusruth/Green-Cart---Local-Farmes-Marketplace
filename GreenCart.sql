-- =====================================
-- GreenCart Database Setup Script
-- Author: G Sai Susruth
-- =====================================

CREATE DATABASE greencart;
USE greencart;

-- DUMMY FARMER TABLE
CREATE TABLE unapproved_farmer (
    fid INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    mobile_no VARCHAR(15) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    dob DATE NOT NULL,
    gov_id VARCHAR(50) NOT NULL UNIQUE,
    is_approved ENUM('pending', 'approved', 'rejected') DEFAULT 'pending'
);

Insert into unapproved_farmer values( 1001,'Suresh Patil','9001234567','suresh.patil@mail.com','sureshpatil','suresh@123','1985-07-15','111122223333','pending');
INSERT INTO unapproved_farmer (name, mobile_no, email, username, password, dob, gov_id) VALUES 
('Lakshmi Devi', '9911223344', 'lakshmi.devi@mail.com', 'lakshmidevi', 'lakshmi@456', '1990-03-25', '222233334444'),
('Mohan Reddy', '9887766554', 'mohan.reddy@mail.com', 'mohanreddy', 'mohan@789', '1988-12-05', '333344445555'),
('Geeta Kumari', '9876543210', 'geeta.kumari@mail.com', 'geetafarms', 'geeta@321', '1992-09-09', '444455556666'),
('Rahul Verma', '9123456789', 'rahul.verma@mail.com', 'rahulverma', 'rahul@pass', '1987-11-19', '555566667777'),
('Anita Sharma', '9011223344', 'anita.sharma@mail.com', 'anitasharma', 'anita@pass', '1991-06-30', '666677778888'),
('Venkatesh Iyer', '9988776655', 'venkat.iyer@mail.com', 'venkatiyer', 'venkat@123', '1983-10-22', '777788889999'),
('Kiran Kumar', '9090909090', 'kiran.kumar@mail.com', 'kirankumar', 'kiran@456', '1986-04-17', '888899990000'),
('Meena Das', '9191919191', 'meena.das@mail.com', 'meenadas', 'meena@789', '1993-01-11', '999900001111'),
('Harish Chandra', '9345678901', 'harish.chandra@mail.com', 'harishchandra', 'harish@123', '1984-08-08', '101010101010');


INSERT INTO unapproved_farmer(fid, name, mobile_no, email, username, password, dob, gov_id) VALUES (1001,'Suresh Patil', '9001234567', 'suresh.patil@mail.com', 'sureshpatil', 'suresh@123', '1985-07-15', '111122223333');
select * from unapproved_farmer;
SELECT * FROM unapproved_farmer WHERE is_approved = 'pending';

-- ADMIN TABLE
CREATE TABLE admin (
    aid INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    mobile_no VARCHAR(15) NOT NULL,
    email_id VARCHAR(100) NOT NULL UNIQUE,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL  -- Store hashed password ideally
);

-- FARMER TABLE (approved farmers)
CREATE TABLE farmer (
    fid INT AUTO_INCREMENT PRIMARY KEY,
    fname VARCHAR(50) NOT NULL,
    mobile_no VARCHAR(15) NOT NULL,
    email_id VARCHAR(100) NOT NULL UNIQUE,
    dob DATE NOT NULL,
    govtid VARCHAR(50) NOT NULL UNIQUE,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    approval_date DATE NOT NULL,
    aid INT NOT NULL,
    FOREIGN KEY (aid) REFERENCES admin(aid)
);

-- CATEGORY TABLE
CREATE TABLE category (
    catid INT AUTO_INCREMENT PRIMARY KEY,
    cname VARCHAR(50) NOT NULL UNIQUE
);

-- PRODUCT TABLE
CREATE TABLE product (
    pid INT AUTO_INCREMENT PRIMARY KEY,
    prod_name VARCHAR(50) NOT NULL,
    price DOUBLE NOT NULL,
    quantity_avail INT NOT NULL,
    date_added DATE NOT NULL,
    des TEXT,
    fid INT NOT NULL,
    catid INT NOT NULL,
    FOREIGN KEY (fid) REFERENCES farmer(fid),
    FOREIGN KEY (catid) REFERENCES category(catid)
);

INSERT INTO product VALUES (202501, 'Tomatoes', 25.50, 100, '2025-08-06', 'Fresh organic tomatoes grown locally.', 1, 1);
-- Vegetables (catid = 1)
INSERT INTO product (prod_name, price, quantity_avail, date_added, des, fid, catid) VALUES
('Potatoes', 20.00, 90, '2025-08-07', 'Brown-skinned potatoes', 2, 1),
('Carrots', 35.00, 60, '2025-08-07', 'Sweet red carrots', 3, 1),
('Onions', 22.00, 120, '2025-08-07', 'Fresh onions from local farm', 4, 1),
('Beans', 40.00, 50, '2025-08-07', 'Green beans', 5, 1),
('Cauliflower', 45.00, 40, '2025-08-07', 'Locally grown cauliflower', 6, 1),
('Brinjal', 30.00, 70, '2025-08-07', 'Purple brinjals', 1, 1),
('Spinach', 15.00, 80, '2025-08-07', 'Organic spinach leaves', 2, 1),
('Cabbage', 28.00, 65, '2025-08-07', 'Green cabbage heads', 3, 1),
('Bottle Gourd', 26.00, 45, '2025-08-07', 'Soft bottle gourds', 4, 1);

-- Fruits (catid = 2)
INSERT INTO product (prod_name, price, quantity_avail, date_added, des, fid, catid) VALUES
('Bananas', 30.00, 50, '2025-08-07', 'Fresh bananas', 5, 2),
('Mangoes', 60.00, 35, '2025-08-07', 'Alphonso mangoes', 6, 2),
('Apples', 100.00, 40, '2025-08-07', 'Kashmiri apples', 1, 2),
('Oranges', 70.00, 55, '2025-08-07', 'Juicy oranges', 2, 2),
('Grapes', 80.00, 45, '2025-08-07', 'Seedless grapes', 3, 2),
('Papaya', 45.00, 30, '2025-08-07', 'Ripe papayas', 4, 2),
('Pineapple', 50.00, 25, '2025-08-07', 'Sweet pineapple', 5, 2),
('Pomegranate', 90.00, 40, '2025-08-07', 'Fresh pomegranates', 6, 2),
('Guava', 35.00, 60, '2025-08-07', 'Green guavas', 1, 2),
('Watermelon', 25.00, 30, '2025-08-07', 'Large watermelons', 2, 2);

-- Dairy (catid = 3)
INSERT INTO product (prod_name, price, quantity_avail, date_added, des, fid, catid) VALUES
('Milk', 45.00, 60, '2025-08-07', 'Cow milk, 1L', 3, 3),
('Curd', 35.00, 50, '2025-08-07', 'Homemade curd', 4, 3),
('Paneer', 80.00, 40, '2025-08-07', 'Fresh paneer', 5, 3),
('Butter', 90.00, 30, '2025-08-07', 'Desi butter', 6, 3),
('Ghee', 500.00, 25, '2025-08-07', 'Cow ghee', 1, 3),
('Cheese', 120.00, 20, '2025-08-07', 'Processed cheese', 2, 3),
('Lassi', 25.00, 50, '2025-08-07', 'Sweet lassi', 3, 3),
('Buttermilk', 20.00, 60, '2025-08-07', 'Chilled buttermilk', 4, 3),
('Cream', 95.00, 20, '2025-08-07', 'Fresh milk cream from farm', 5, 3),
('Yogurt', 40.00, 35, '2025-08-07', 'Thick homemade yogurt', 6, 3); 

-- Grains (catid = 4)
INSERT INTO product (prod_name, price, quantity_avail, date_added, des, fid, catid) VALUES
('Wheat', 28.00, 100, '2025-08-07', 'Fresh wheat grains', 1, 4),
('Rice', 40.00, 90, '2025-08-07', 'Long grain rice', 2, 4),
('Barley', 35.00, 80, '2025-08-07', 'Barley grains', 3, 4),
('Corn', 30.00, 75, '2025-08-07', 'Dry corn kernels', 4, 4),
('Bajra', 33.00, 60, '2025-08-07', 'Pearl millet', 5, 4),
('Jowar', 32.00, 55, '2025-08-07', 'Sorghum grains', 6, 4),
('Ragi', 34.00, 45, '2025-08-07', 'Finger millet', 1, 4),
('Foxtail Millet', 50.00, 40, '2025-08-07', 'Thinai variety', 2, 4),
('Barnyard Millet', 48.00, 35, '2025-08-07', 'Low GI millet', 3, 4),
('Broken Rice', 20.00, 90, '2025-08-07', 'Used for idli/dosa', 4, 4);

-- Spices (catid = 5)
INSERT INTO product (prod_name, price, quantity_avail, date_added, des, fid, catid) VALUES
('Turmeric Powder', 150.00, 25, '2025-08-07', 'Organic haldi powder', 5, 5),
('Chilli Powder', 140.00, 30, '2025-08-07', 'Red chilli powder', 6, 5),
('Coriander Powder', 130.00, 20, '2025-08-07', 'Dhaniya powder', 1, 5),
('Cumin Seeds', 180.00, 35, '2025-08-07', 'Whole jeera seeds', 2, 5),
('Mustard Seeds', 70.00, 40, '2025-08-07', 'Black mustard seeds', 3, 5),
('Black Pepper', 200.00, 15, '2025-08-07', 'Whole peppercorns', 4, 5),
('Cardamom', 800.00, 10, '2025-08-07', 'Green elaichi', 5, 5),
('Cloves', 600.00, 12, '2025-08-07', 'High aroma cloves', 6, 5),
('Cinnamon', 250.00, 18, '2025-08-07', 'Dalchini sticks', 1, 5),
('Fenugreek Seeds', 100.00, 22, '2025-08-07', 'Methi seeds', 2, 5);

-- Pulses (catid = 6)
INSERT INTO product (prod_name, price, quantity_avail, date_added, des, fid, catid) VALUES
('Toor Dal', 95.00, 70, '2025-08-07', 'Premium toor dal', 3, 6),
('Moong Dal', 85.00, 60, '2025-08-07', 'Yellow moong', 4, 6),
('Urad Dal', 90.00, 65, '2025-08-07', 'Black gram', 5, 6),
('Masoor Dal', 80.00, 55, '2025-08-07', 'Red lentils', 6, 6),
('Chana Dal', 88.00, 75, '2025-08-07', 'Split Bengal gram', 1, 6),
('Rajma', 100.00, 50, '2025-08-07', 'Red kidney beans', 2, 6),
('Green Gram', 92.00, 45, '2025-08-07', 'Whole moong', 3, 6),
('Black Eyed Peas', 89.00, 38, '2025-08-07', 'Lobia', 4, 6),
('Horse Gram', 78.00, 40, '2025-08-07', 'Kulthi', 5, 6),
('Kabuli Chana', 110.00, 30, '2025-08-07', 'White chickpeas', 6, 6);

-- CUSTOMER TABLE
CREATE TABLE customer (
    cid INT AUTO_INCREMENT PRIMARY KEY,
    cname VARCHAR(50) NOT NULL,
    mobile_no VARCHAR(15) NOT NULL,
    email_id VARCHAR(100) NOT NULL UNIQUE,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    dob DATE NOT NULL,
    reg_date DATE NOT NULL,
    address TEXT
);

-- ORDERS TABLE - stores the main order information
CREATE TABLE orders (
    oid INT AUTO_INCREMENT PRIMARY KEY,
    cid INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    total_amount DOUBLE NOT NULL DEFAULT 0.0,
    payment_mode VARCHAR(20) DEFAULT 'COD',
    delivery_status ENUM('pending', 'delivered', 'cancelled') DEFAULT 'pending',
    delivery_address TEXT,
    FOREIGN KEY (cid) REFERENCES customer(cid) ON DELETE CASCADE
);

-- ORDER_ITEM TABLE - stores individual items within each order
CREATE TABLE order_item (
    oitemid INT AUTO_INCREMENT PRIMARY KEY,
    oid INT NOT NULL,
    pid INT NOT NULL,
    fid INT NOT NULL,                
    quantity INT NOT NULL,
    price_per_unit DOUBLE NOT NULL,  -- Price at time of order
    total_price DOUBLE NOT NULL,     -- quantity * price_per_unit
    FOREIGN KEY (oid) REFERENCES orders(oid) ON DELETE CASCADE,
    FOREIGN KEY (pid) REFERENCES product(pid) ON DELETE CASCADE,
    FOREIGN KEY (fid) REFERENCES farmer(fid) ON DELETE CASCADE
);

-- RATING TABLE
CREATE TABLE rating (
    rid INT AUTO_INCREMENT PRIMARY KEY,
    rdes TEXT,
    rating INT CHECK (rating >= 1 AND rating <= 5),
    fid INT NOT NULL,
    FOREIGN KEY (fid) REFERENCES farmer(fid)
);

INSERT INTO admin (aid, name, mobile_no, email_id, username, password) VALUES
(1, 'Anjali Sharma', '9876543210', 'anjali@gmail.com', 'anjali_admin', 'pass123'),
(2, 'Ravi Kumar', '9123456780', 'ravi@gmail.com', 'ravi_admin', 'admin@123'),
(3, 'Meena Joshi', '9001234567', 'meena@gmail.com', 'meena_admin', 'meena@456'),
(4, 'Arun Singh', '9898989898', 'arun@gmail.com', 'arun_admin', 'arun@789'),
(5, 'Sneha Reddy', '9012345678', 'sneha@gmail.com', 'sneha_admin', 'sneha@321');

DELIMITER $$
CREATE TRIGGER after_farmer_approval_update
AFTER UPDATE ON unapproved_farmer
FOR EACH ROW

BEGIN
    IF NEW.is_approved = 'approved' AND OLD.is_approved = 'pending' THEN
        INSERT INTO farmer (fname, mobile_no, email_id, dob, govtid, username, password, approval_date, aid)
        VALUES (NEW.name, NEW.mobile_no, NEW.email, NEW.dob, NEW.gov_id, NEW.username, NEW.password, CURDATE(), 1);
    END IF;
END$$
DELIMITER ;

## Database Setup
1. Open MySQL Workbench / CLI
2. Run GreenCart.sql
3. Database will be created automatically
4. Update DB credentials in project
5. Run the application