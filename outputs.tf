output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnets" {
  value = module.vpc.public_subnets
}

output "private_subnets" {
  value = module.vpc.private_subnets
}

output "public_sg_id" {
  value = module.security.public_sg_id
}

output "private_sg_id" {
  value = module.security.private_sg_id
}

output "public_ip" {
  value = module.ec2_public.public_ip
}