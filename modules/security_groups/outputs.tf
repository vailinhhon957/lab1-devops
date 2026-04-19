output "public_sg_id" {
  value = aws_security_group.lab1_sg.id
}

output "private_sg_id" {
  value = aws_security_group.private_ec2_sg.id
}
