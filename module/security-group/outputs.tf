output "security_group_id" {
  value       = aws_security_group.security_group.id
  description = "ID from Security group that was created by module"
}
