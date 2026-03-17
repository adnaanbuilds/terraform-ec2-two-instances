output "instance_ids" {
  description = "IDs of the created EC2 instances."
  value       = [for i in aws_instance.this : i.id]
}

output "public_ips" {
  description = "Public IPs of the created EC2 instances (if assigned)."
  value       = { for name, i in aws_instance.this : name => i.public_ip }
}

output "public_dns" {
  description = "Public DNS names of the created EC2 instances (if assigned)."
  value       = { for name, i in aws_instance.this : name => i.public_dns }
}

