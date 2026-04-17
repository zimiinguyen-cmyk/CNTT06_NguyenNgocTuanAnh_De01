CREATE DATABASE ecommerce;
USE ecommerce;

CREATE TABLE categories(
category_id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
category_name VARCHAR(100) NOT NULL PRIMARY KEY,
category_description TEXT(255),
category_status INT NOT NULL DEFAULT 1 CHECK (status IN (0,1))
);

CREATE TABLE posts(
post_id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
post_title VARCHAR(150) NOT NULL,
post_content TEXT NOT NULL CHECK (post_content > 255),
post_status INT NOT NULL DEFAULT 1 CHECK (status IN (0,1)),
created_at TIME,
category_id INT NOT NULL,
category_id INT,
FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

INSERT categories(category_name, category_description, category_status)
VALUE('Đồ hồ', 'Danh sách dồng hồ', 1),
	 ('IPhone', 'Dnh sách điện thoại', 1),
     ('Đồ ăn', 'Danh sách đồ ăn', 1);
     
INSERT post(post_title, post_content, post_status, category_id)
VALUE ('Đồng hồ mạ vàng', 'Đồng hồ mạ vàng thường được làm từ một lớp vàng mỏng phủ lên bề mặt đồng hồ', 1, 1),
      ('IPhone 16 Pro Max', 'iPhone 16 Pro Max có thiết kế titan nhẹ và bền bỉ, với màn hình Super Retina XDR 6,9 inch', 1,2),
      ('Bò CuBe', 'Giống gốc nhập khẩu tại Nhật', 1,3),
      ('Pizza', 'Nguồn gốc tại Mỹ', 1, 3),
      ('Đồng hồ kim cương', 'Đồng dược đính kim cương lấp lánh', 1,1);