-- Statustypes 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (10, 'offline'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (11, 'online'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (12, 'banned'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (13, 'deactivated'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (20, 'available'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (21, 'sold out'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (22, 'not for sale'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (23, 'coming soon'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (30, 'to be paid'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (31, 'complete'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (32, 'canceled'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (33, 'locked'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (34, 'refunded'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (40, 'waiting for delivery'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (41, 'shipped'); 

  

INSERT INTO STATUSTYPES (status_type, description) 

VALUES (42, 'arrived'); 

  

-- Logtypes 

  

INSERT INTO LOGTYPES (log_type, description) 

VALUES (300, 'login'); 

  

INSERT INTO LOGTYPES (log_type, description) 

VALUES (301, 'logout'); 

  

INSERT INTO LOGTYPES (log_type, description) 

VALUES (302, 'update profile'); 

  

INSERT INTO LOGTYPES (log_type, description) 

VALUES (303, 'edit address'); 

  

INSERT INTO LOGTYPES (log_type, description) 

VALUES (304, 'edit credit card'); 

  

INSERT INTO LOGTYPES (log_type, description) 

VALUES (305, 'make an order'); 

  

-- Staffs 

INSERT INTO USERS (email, first_name, last_name, password, created_by, created_date, status_type, gender) 

VALUES ('root@system.admin.com', 'root', 'admin', 'admin2', 'System', CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(10, 1); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s1@staff.com', 'test', 'test', 'admin',  '265841579', 'System', CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(5, 2); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s2@staff.com', 'testB', 'testB', 'admin', '123985462', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(5, 3); 

  

-- Customers 

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u1@user.com', 'testuserA', 'testuserA', 'user', '98541246', 'System',  CURRENT_TIMESTAMP, '1999-08-31', 10, 'female'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (4); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u2@user.com', 'testuserB', 'testuserB', 'user', '451246982', 'System',  CURRENT_TIMESTAMP, '2000-05-11', 10, 'male'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (5); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u3@user.com', 'testuserC', 'testuserC', 'user', '24346982', 'System',  CURRENT_TIMESTAMP, '2002-05-21', 10, 'male'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (6); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u4@user.com', 'testuserD', 'testuserD', 'user', '13423582', 'System',  CURRENT_TIMESTAMP, '2002-05-21', 10, 'female'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (7); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u5@user.com', 'testuserE', 'testuserE', 'user', '623346382', 'System',  CURRENT_TIMESTAMP, '1992-06-11', 10, 'female'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (8); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u6@user.com', 'testuserF', 'testuserF', 'user', '32563982', 'System',  CURRENT_TIMESTAMP, '1996-01-01', 10, 'bisexual'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (9); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u7@user.com', 'testuserG', 'testuserG', 'user', '12363982', 'System',  CURRENT_TIMESTAMP, '1998-10-31', 10, 'female'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (10); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u8@user.com', 'testuserH', 'testuserH', 'user', '923263982', 'System',  CURRENT_TIMESTAMP, '1976-11-26', 10, 'male'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (11); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u9@user.com', 'testuserJ', 'testuserJ', 'user', '125663982', 'System',  CURRENT_TIMESTAMP, '1992-03-30', 10, 'female'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (12); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u10@user.com', 'testuserK', 'testuserK', 'user', '252539823', 'System',  CURRENT_TIMESTAMP, '1976-09-26', 10, 'female'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (13); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u11@user.com', 'testuserL', 'testuserL', 'user', '81563902', 'System',  CURRENT_TIMESTAMP, '1982-12-05', 10, 'male'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (14); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u12@user.com', 'testuserL', 'testuserL', 'user', '72543419', 'System',  CURRENT_TIMESTAMP, '2002-01-28', 10, 'male'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (15); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u13@user.com', 'testuserM', 'testuserM', 'user', '57523841', 'System',  CURRENT_TIMESTAMP, '1972-03-23', 10, 'female'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (16); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u14@user.com', 'testuserN', 'testuserN', 'user', '642561982', 'System',  CURRENT_TIMESTAMP, '1999-02-11', 10, 'male'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (17); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u15@user.com', 'testuserO', 'testuserO', 'user', '10823952', 'System',  CURRENT_TIMESTAMP, '1969-07-17', 10, 'male'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (18); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u16@user.com', 'testuserP', 'testuserP', 'user', '25633282', 'System',  CURRENT_TIMESTAMP, '1997-04-24', 10, 'bisexual'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (19); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u17@user.com', 'testuserQ', 'testuserQ', 'user', '82539812', 'System',  CURRENT_TIMESTAMP, '1998-03-23', 10, 'male'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (20); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u18@user.com', 'testuserR', 'testuserR', 'user', '21325392', 'System',  CURRENT_TIMESTAMP, '2001-11-04', 10, 'male'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (21); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u19@user.com', 'testuserS', 'testuserS', 'user', '19834392', 'System',  CURRENT_TIMESTAMP, '1994-10-14', 10, 'female'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (22); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, dob, status_type, gender) 

VALUES ('u20@user.com', 'testuserT', 'testuserT', 'user', '31439232', 'System',  CURRENT_TIMESTAMP, '2001-03-24', 10, 'female'); 

  

INSERT INTO CUSTOMERS (user_id) 

VALUES (23); 

  

-- Products 

  

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (1,'Phone','Computer',100,50); 

  

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (2,'Product2',' Computer ',500,20); 

 

 

 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (3,'Product3',' Computer ',500,10); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (4,'Product4',' Computer ',50,230); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (5,'Product5',' Computer ',530,5); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (6,'Product6',' Computer ',400,6); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (7,'Product7','Software',20,1); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (8,'Product8','Software',500,9); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (9,'Product9','Software',10,25); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (10,'Product10','Software',150,31); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (11,'Product11','Software',5,7); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (12,'Product12','Software',503,14); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (13,'Product13',' Other ',760,23); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (14,'Product14',' Other ',10,20); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (15,'Product15',' Other ',2,20); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (16,'Product16',' Other ',3,19); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (17,'Product17',' Other ',40,200); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (18,'Product18',' Other ',75,500); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (19,'Product19','Software',23,100); 

 

INSERT INTO PRODUCTS (product_id, product_name, product_type,product_price,product_quantity) 

VALUES (20,'Product20','Software',90,90); 

 

 

  

/*Abandon 

-- Catalogue 

  

INSERT INTO CATALOGUE (launch_date, product_id, status_type) 

VALUES ('2022-06-02', 1, 23); 

  

INSERT INTO CATALOGUE (launch_date, product_id, status_type) 

VALUES ('2022-06-02', 1, 23); 

  

INSERT INTO CATALOGUE (launch_date, product_id, status_type) 

VALUES ('2022-06-02', 1, 23); 

  

INSERT INTO CATALOGUE (launch_date, product_id, status_type) 

VALUES ('2022-04-02', 2, 20); 

  

INSERT INTO CATALOGUE (launch_date, product_id, status_type) 

VALUES ('2022-04-12', 2, 21); 

*/ 

  

-- LOG 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-05-04 21:38:21', 300, 1); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-05-04 22:18:01', 301, 1); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-05-06 14:21:31', 300, 2); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-05-06 15:05:51', 301, 2); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-05-02 07:28:21', 300, 3); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-05-02 09:22:11', 301, 3); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-30 16:11:31', 300, 4); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-30 18:15:01', 301, 4); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-29 23:59:11', 300, 5); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-30 00:45:32', 301, 5); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-03-29 23:52:11', 300, 6); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-03-30 00:45:31', 301, 6); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-01-30 03:19:11', 300, 7); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-01-30 03:25:02', 301, 7); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-01-29 23:29:21', 300, 8); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-01-30 00:35:32', 301, 8); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-27 23:59:11', 300, 9); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-28 00:45:32', 301, 9); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-03-19 23:59:11', 300, 10); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-03-20 00:45:32', 301, 10); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-03-09 23:59:11', 300, 11); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-03-10 00:45:32', 301, 11); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-03-14 23:59:11', 300, 12); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-03-15 00:45:32', 301, 12); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-03-29 13:19:21', 300, 13); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-03-29 14:42:02', 301, 13); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-19 23:51:01', 300, 14); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-20 00:42:34', 301, 14); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-12 09:50:41', 300, 15); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-12 10:12:33', 301, 15); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-09 12:09:12', 300, 16); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-09 12:45:52', 301, 16); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-02-12 21:02:13', 300, 17); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-02-12 21:15:02', 301, 17); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-01-16 22:59:11', 300, 18); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-01-16 23:15:02', 301, 18); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-02-22 20:14:10', 300, 19); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-02-22 21:01:25', 301, 19); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-26 15:29:11', 300, 20); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-26 15:48:30', 301, 20); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-15 13:25:32', 300, 21); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-15 13:58:31', 301, 21); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-29 14:18:21', 300, 22); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-29 15:05:36', 301, 22); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-13 22:51:11', 300, 23); 

  

INSERT INTO LOGS (created_time, log_type, user_id) 

VALUES ('2022-04-13 23:15:32', 301, 23); 

  

 -- Shipments 

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-04-29', 'Sydney', 41); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-03-16', 'Sydney', 10); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-04-02', 'Sydney', 11); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-04-05', 'Sydney', 12); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-04-21', 'Sydney', 13); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-03-13', 'Sydney', 20); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-04-09', 'Sydney', 21); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-04-20', 'Sydney', 22); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-02-29', 'Sydney', 23); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-09-16', 'Sydney', 30); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-05-22', 'Sydney', 31); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-06-15', 'Sydney', 32); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-07-21', 'Sydney', 33); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-08-16', 'Sydney', 34); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-12-02', 'Sydney', 40); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-01-15', 'Sydney', 41); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-06-29', 'Sydney', 31); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-09-16', 'Sydney', 21); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-03-12', 'Sydney', 23); 

  

INSERT INTO SHIPMENTS (shipment_method, shipment_date, shipment_address, status_type) 

VALUES ('Post', '2022-04-06', 'Sydney', 13); 

 

-- Orders 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-12', 1, 1, 31, '123456'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-13', 2,2,20, '133529'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-14', 3, 3, 33, '133242'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-14', 4, 4, 10, '124523'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-15', 5, 5, 11, '134567'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-16', 6, 6, 12, '123563'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-17', 7, 7, 13, '123457'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-18', 8, 8, 23, '123458'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-19', 9, 9, 11, '123459'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-20', 10, 10, 23, '123410'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-21', 11, 11, 22, '123411'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-22', 12, 12, 41, '123412'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-23', 13, 13, 42, '123413'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-24', 14, 14, 21, '123414'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-25', 15, 15, 40, '123415'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-25', 16, 16, 20, '123416'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-26', 17, 17, 11, '123417'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-27', 18, 18, 41, '123418'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-28', 19, 19, 33, '123419'); 

 

INSERT INTO ORDERS (order_created_time, customer_id, shipment_id, status_type, contact_info) 

VALUES ('2022-04-29', 20, 20, 13, '123420'); 

 

  

-- Payments 

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (1, 'credit card', '2022-04-29', 345.5, 3920145623859438, 765, '12/25', 'Finished', 1); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (2, 'credit card', '2022-04-30', 50, 3452190238472736, 358, '03/26', 'Finished', 2); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (3, 'credit card', '2021-07-22', 635, 7282930184759273, 886, '06/22', 'Finished', 3); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (4, 'credit card', '2021-03-21', 79.5, 3452190238472736, 358, '03/26', 'Finished', 4); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (5, 'credit card', '2021-12-05', 50, 3452190238472736, 358, '03/26', 'Finished', 5); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (6, 'credit card', '2021-10-17', 352, 7282930184759273, 886, '06/22', 'Finished', 6); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (7, 'credit card', '2021-04-30', 50, 3452190238472736, 358, '03/26', 'Finished', 7); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (8, 'debit card', '2021-03-15', 68.5, 5098234512938245, 629, '05/27', 'Finished', 8); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (9, 'debit card', '2021-11-30', 230, 5098234512938245, 629, '05/27', 'Finished', 9); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (10, 'debit card', '2021-12-25', 26.8, 5777888342579091, 326, '11/28', 'Finished', 10); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (11, 'debit card', '2022-01-21', 50, 5098234512938245, 629, '05/27', 'Finished', 11); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (12, 'debit card', '2022-02-12', 73.5, 5777888342579091, 326, '11/28', 'Finished', 12); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (13, 'debit card', '2021-04-17', 238, 5098234512938245, 629, '05/27', 'Finished', 13); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (14, 'debit card', '2021-11-03', 91, 5777888342579091, 326, '11/28', 'Finished', 14); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (15, 'debit card', '2021-04-30', 36, 6920128374912739, 213, '05/22', 'Finished', 15); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (16, 'debit card', '2020-02-12', 360.8, 6920128374912739, 213, '05/22', 'Finished', 16); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (17, 'debit card', '2022-04-25', 120.3, 6920128374912739, 213, '05/22', 'Waiting', 17); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (18, 'credit card', '2022-05-10', 100.5, 7282930184759273, 886, '06/22', 'Waiting', 18); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (19, 'debit card', '2022-05-12', 32, 6920128374912739, 213, '05/22', 'Waiting', 19); 

  

INSERT INTO PAYMENTS (payment_id, payment_method, payment_date, payment_amount, card_number, cvv_number, expiry_date, payment_status, order_id) 

VALUES (20, 'credit card', '2022-05-01', 234, 7282930184759273, 886, '06/22', 'Waiting', 20); 

 

--Append Staffs 

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s3@staff.com', 'testC', 'testC', 'admin', '632051462', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(8, 24); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s4@staff.com', 'testD', 'testD', 'admin', '633651462', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(2, 25); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s5@staff.com', 'testE', 'testE', 'admin', '122951462', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(1, 26); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s6@staff.com', 'testF', 'testF', 'admin', '368211462', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(9, 27); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s7@staff.com', 'testG', 'testG', 'admin', '438279610', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(4, 28); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s8@staff.com', 'testH', 'testH', 'admin', '413555422', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(6, 29); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s9@staff.com', 'testI', 'testI', 'admin', '168396142', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(4, 30); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s10@staff.com', 'testJ', 'testJ', 'admin', '321420896', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(7, 31); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s11@staff.com', 'testK', 'testK', 'admin', '630851497', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(5, 32); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s12@staff.com', 'testL', 'testL', 'admin', '398652462', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(3, 33); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s13@staff.com', 'testM', 'testM', 'admin', '634012582', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(4, 34); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s14@staff.com', 'testN', 'testN', 'admin', '863109845', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(7, 35); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s15@staff.com', 'testO', 'testO', 'admin', '986045782', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(9, 36); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s16@staff.com', 'testP', 'testP', 'admin', '451052164', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(6, 37); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s17@staff.com', 'testQ', 'testQ', 'admin', '362084687', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(5, 38); 

  

INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s18@staff.com', 'testR', 'testR', 'admin', '301429688', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 

  

INSERT INTO STAFFS (permission_level, user_id) 

VALUES(2, 39); 

  
INSERT INTO USERS (email, first_name, last_name, password, phone, created_by, created_date, status_type, gender) 

VALUES ('s19@staff.com', 'testS', 'testS', 'admin', '685245172', 'System',  CURRENT_TIMESTAMP, 10, 'unknown'); 


INSERT INTO STAFFS (permission_level, user_id) 

VALUES(7, 40); 
