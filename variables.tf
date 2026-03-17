variable "region" {
  description = "AWS region to deploy into."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefix used for naming/tagging."
  type        = string
  default     = "tf-ec2"
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t2.micro"
}

variable "instance_count" {
  description = "Number of EC2 instances to create."
  type        = number
  default     = 2

  validation {
    condition     = var.instance_count >= 1
    error_message = "instance_count must be >= 1."
  }
}

variable "key_name" {
  description = "Optional EC2 key pair name for SSH (must already exist in AWS)."
  type        = string
  default     = null
}

variable "ssh_allowed_cidrs" {
  description = "Optional list of CIDR blocks allowed to SSH (port 22). Leave empty to disable SSH ingress."
  type        = list(string)
  default     = []
}

