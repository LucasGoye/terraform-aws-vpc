provider "aws" {
  region = var.aws_region
}

data "http" "my_ip" {
  url = "https://checkip.amazonaws.com"
}

module "vpc" {
  source          = "./modules/vpc"
  environment     = var.environment
  cidr_block      = var.cidr_block
  name            = var.name
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
}

module "security" {
  source = "./modules/security"
  vpc_id = module.vpc.vpc_id
  my_ip  = "${chomp(data.http.my_ip.response_body)}/32"
}

module "ec2_public" {
  source = "./modules/ec2"

  name = "public-ec2"

  subnet_id = module.vpc.public_subnets[0]
  security_group_ids = [
    module.security.public_sg_id
  ]

  instance_type        = "t3.micro"
  key_name             = aws_key_pair.this.key_name
  associate_public_ip  = true
  iam_instance_profile = module.ec2_role.instance_profile_name

  user_data = <<-EOF
            #!/bin/bash
            dnf update -y
            dnf install -y nginx amazon-ssm-agent
            systemctl enable nginx
            systemctl start nginx
            systemctl enable amazon-ssm-agent
            systemctl start amazon-ssm-agent
            EOF
}

module "ec2_private" {
  source = "./modules/ec2"

  name = "private-ec2"

  subnet_id = module.vpc.private_subnets[0]
  security_group_ids = [
    module.security.private_sg_id
  ]

  instance_type        = "t3.micro"
  key_name             = aws_key_pair.this.key_name
  associate_public_ip  = false
  iam_instance_profile = module.ec2_role.instance_profile_name
}

resource "aws_key_pair" "this" {
  key_name   = "aws-ec2-tf"
  public_key = file("~/.ssh/aws-ec2-tf.pub")
}

module "ec2_role" {
  source = "./modules/iam-ec2-role"
  name   = "ec2-ssm-role"
}

