-- Phân tích: 
-- Ở hướng 1 thì chúng ta gộp tất cả sau đó mới dùng để having để lọc sau đó mới truy vấn ra bên ngoài 
-- Ở hướng 2 thì chúng ta sẽ dùng where để lọc ra các status = 'completed' sâu đó mới gộp theo tên của khách sạn sau đó mới dùng having 

-- So sánh: 
-- Về phần hiệu năng thì ở hướng thứ 2 nó tối ưu hơn vì nó đã dùng where để lọc bớt nên phần ở dưới nó sẽ phải xử lí nhiều hơn 
-- Còn ở hướng 1 thì chưa lọc nên nó có tất cả các trạng thái từ đó rất nhiều dữ liệu nên nó xử lí sẽ bị lâu hơn, gộp thành quá nhiều bảng vì thế phải lọc trước khi xử lí phần sau 

-- Sửa code: 
select 
    hotel_name
from orders
where status = 'completed'
group by hotel_name
having
    count(order_id) >= 50 and avg(total_price) > 3000000;