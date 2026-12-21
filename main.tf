module "vpc" {
  source = "./modules/vpc"

  vpc_cidr            = "10.0.0.0/16"
  public_subnet_cidr  = "10.0.1.0/24"
  private_subnet_cidr = "10.0.2.0/24"
}
module "security" {
  source = "./modules/security"

  vpc_id   = module.vpc.vpc_id
  ssh_cidr = var.ssh_cidr
}
module "ec2" {
  source = "./modules/ec2"

  subnet_id         = module.vpc.public_subnet_id
  security_group_id = module.security.security_group_id
  instance_type     = "t3.micro"
  public_key        = file(pathexpand("~/.ssh/terraform-aws-key.pub"))
}
