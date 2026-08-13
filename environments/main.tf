module "networking" {
  source             = "../modules/networking"
  public_subnet_cidr = "10.0.1.0/24"
}
module "security" {
  source = "../modules/security"
  vpc_id = module.networking.vpc_id
}
module "compute" {
  source    = "../modules/compute"
  subnet_id = module.networking.public_subnet
  vpc_id    = module.networking.vpc_id
  security_group_id = module.security.security_group_id
}
