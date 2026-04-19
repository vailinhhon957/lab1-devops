# Lab 1 - Terraform AWS Infrastructure

## 1. Gioi thieu
Lab này sử dụng Terraform để chạy các phần sau:

- 1 VPC
- 1 public subnet
- 1 private subnet
- 1 Internet Gateway
- 1 NAT Gateway
- 2 route tables
- 2 EC2 instances:
  - 1 EC2 trong public subnet
  - 1 EC2 trong private subnet
- Security Groups

Phần hạ tầng được tách thành 3 modules chính

- `modules/vpc`
- `modules/security_groups`
- `modules/ec2`

## 2. Cấu trúc thư mục

```text
project1/
|-- main.tf
|-- outputs.tf
|-- providers.tf
|-- terraform.tfvars
|-- variables.tf
|-- versions.tf
|-- modules/
|   |-- vpc/
|   |   |-- main.tf
|   |   |-- variables.tf
|   |   `-- outputs.tf
|   |-- security_groups/
|   |   |-- main.tf
|   |   |-- variables.tf
|   |   `-- outputs.tf
|   `-- ec2/
|       |-- main.tf
|       |-- variables.tf
|       `-- outputs.tf
`-- README.md
```

## 4. Cấu hình biến đầu vào

File `terraform.tfvars` đang dùng các biến chính sau

aws_region          = "ap-southeast-1"
project_name        = "lab1"
vpc_cidr            = "10.0.0.0/16"
public_subnet_cidr  = "10.0.1.0/24"
private_subnet_cidr = "10.0.2.0/24"
availability_zone   = "ap-southeast-1a"

my_ip         = "YOUR_PUBLIC_IP/32"
ami_id        = "ami-xxxxxxxxxxxxxxxxx"
instance_type = "t3.micro"
key_name      = "lab1-kp"


- `my_ip` là ip public của máy thật của bạn
- `key_name` la tên của keypair bạn tạo

## 5. Cách chạy lab

Di chuyển vào thư mục project

- cd tới nơi bạn lưu thư mục
- Sau đó lần lượt chạy các lệnh
- terraform init

- Kiểm tra định dạng cấu hình bằng các lệnh:
    terraform fmt -check
    terraform validate

- Xem trước kế hoạch:
    terraform plan
- Triển khai hạ tầng
    terraform apply

## 6. Kiểm tra kết quả sau khi deploy

- Lấy output:
    terraform output

- Liệt kê state:
    terraform state list

Bạn có thể kiểm tra thêm trên AWS Console để đảm bảo hệ thống đã được triển khai đúng:

- VPC đã được tạo
- Public Subnet và Private Subnet đã được tạo
- NAT Gateway đã được tạo
- Public EC2 có Public IP
- Private EC2 không có Public IP
- Security Group của public EC2 chỉ cho phép SSH từ my_ip

## 7. Mô tả các module

### `modules/vpc`

Module này tạo:
- VPC
- Public subnet
- Private subnet
- Internet Gateway
- Elastic IP cho NAT Gateway
- NAT Gateway
- Public route table
- Private route table
- Route table associations

### `modules/security_groups`

Module này tạo

- lab1_sg: cho phép kết nối SSH vào Public EC2 từ địa chỉ IP cá nhân (my_ip)
- private_ec2_sg: cho phép kết nối SSH vào Private EC2 chỉ từ Public EC2
### `modules/ec2`

Module này tạo

- 1 public EC2 trong public subnet
- 1 private EC2 trong private subnet

## 8. Test cases

Dưới đây là các test case có thể dùng để xác minh từng dịch vụ đã được triển khai thành công.

### Test case 1 - Kiểm tra cấu hình Terraform hợp lệ


terraform validate


Kết quả mong đợi:

- Hiển thị thông báo `Success! The configuration is valid.`

### Test case 2 - Kiểm tra state đã được tạo


terraform state list


Kết quả mong đợi:

- Hiển thị danh sách các tài nguyên đã được Terraform quản lý trong state

### Test case 3 - Kiểm tra outputs


terraform output


Kết quả mong đợi:

- Hiện `vpc_id`, `public_subnet_id`, `private_subnet_id`
- Hiện `public_ec2_id`, `public_ec2_public_ip`
- Hiện `private_ec2_id`, `private_ec2_private_ip`

### Test case 4 - Kiểm tra Security Groups

Kiem tra tren AWS Console hoac bang AWS CLI:

aws ec2 describe-security-groups --region ap-southeast-1


Ket qua mong doi:

- Security Group của Public EC2 mở cổng 22 (SSH) chỉ cho my_ip
- Security Group của Private EC2 mở cổng 22 chỉ từ Security Group của Public EC2

### Test case 5 - Kiểm tra EC2

Kiểm tra trên AWS Console hoặc bằng AWS CLI:


aws ec2 describe-instances --region ap-southeast-1

Kết quả mong đợi:

- Public EC2 đang chạy và có public IP
- Private EC2 đang chạy và không có public IP

## 9. Bảo mật

Dự án đã áp dụng các nguyên tắc bảo mật cơ bản bằng Security Groups:

- Public EC2 chỉ mở SSH từ địa chỉ IP cá nhân
- Private EC2 không mở kết nối trực tiếp ra Internet
- Private EC2 chỉ cho phép SSH từ Public EC2 thông qua Security Group


## 10. Hủy hạ tầng để tránh phát sinh chi phí

Sau khi hoàn thành bài lab và chụp các bằng chứng cần thiết, nên hủy toàn bộ hạ tầng để tránh phát sinh chi phí AWS.

terraform destroy

