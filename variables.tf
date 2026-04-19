variable "aws_region" {
  default = "ap-southeast-1"
}
variable "project_name" {
  default = "lab1-project"
}
variable "vpc_cidr" {
  default = "10.0.0.0/16"
}
variable "public_subnet_cidr" {
  default = "10.0.1.0/24"
}
variable "private_subnet_cidr" {
  default = "10.0.2.0/24"
}
variable "availability_zone" {
  default = "ap-southeast-1a"
}
variable "my_ip" {
  description = "192.168.1.14"
  type        = string
}
variable "ami_id" {
  description = "AMI EC2"
  type        = string
}

variable "instance_type" {
  default = "t3.micro"
}

variable "key_name" {
  description = "lab1-kp"
  type        = string
}
