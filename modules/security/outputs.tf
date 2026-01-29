output "public_sg_id" {
  value       = aws_security_group.public.id
  description = "Public security group ID"
}

output "private_sg_id" {
  value       = aws_security_group.private.id
  description = "Private security group ID"
}