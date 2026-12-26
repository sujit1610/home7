output "instance_id" {
  value       = aws_instance.myec2.id
  description = "The ID of created EC2 instance"
}
output "instance_public_id" {
  value       = aws_instance.myec2.public_ip
  description = "The public IP of created EC2 instance"
}