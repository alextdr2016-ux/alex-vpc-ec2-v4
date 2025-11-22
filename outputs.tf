output "vpc_id" {
  value       = aws_vpc.alex_vpc_v4.id
  description = "The ID of the VPC"
}

output "instance_public_ip" {
  value       = aws_instance.alex_public_instance_v4.public_ip
  description = "The public IP of the EC2 instance"
}

output "subnet_id" {
  value       = aws_subnet.alex_public_subnet_v4.id
  description = "The public Subnet of the vpc"
}

output "security_group_id" {
  value       = aws_security_group.alex_sg_v4.id
  description = "The security group of the EC2 instance"
}

output "instance_id" {
  value       = aws_instance.alex_public_instance_v4.id
  description = "The public Instance of the vpc"
}