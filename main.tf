provider "aws" {
  region = var.region
}

data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default_vpc" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

locals {
  selected_subnet_ids = slice(sort(data.aws_subnets.default_vpc.ids), 0, min(length(data.aws_subnets.default_vpc.ids), var.instance_count))
  instances = {
    for idx in range(var.instance_count) : format("%s-%02d", var.project_name, idx + 1) => {
      name      = format("%s-%02d", var.project_name, idx + 1)
      subnet_id = local.selected_subnet_ids[idx % length(local.selected_subnet_ids)]
    }
  }
}

resource "aws_security_group" "ec2" {
  name        = "${var.project_name}-sg"
  description = "Security group for ${var.project_name} EC2 instances"
  vpc_id      = data.aws_vpc.default.id

  dynamic "ingress" {
    for_each = length(var.ssh_allowed_cidrs) == 0 ? [] : [1]
    content {
      description = "SSH"
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = var.ssh_allowed_cidrs
    }
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "${var.project_name}-sg"
    Project = var.project_name
  }
}

resource "aws_instance" "this" {
  for_each = local.instances

  ami                         = data.aws_ami.al2023.id
  instance_type               = var.instance_type
  subnet_id                   = each.value.subnet_id
  vpc_security_group_ids      = [aws_security_group.ec2.id]
  associate_public_ip_address = true
  key_name                    = var.key_name

  tags = {
    Name    = each.value.name
    Project = var.project_name
  }
}

