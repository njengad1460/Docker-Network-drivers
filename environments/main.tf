module "networking" {
  source = "../modules/networking"
  public_subnet_cidr = "10.0.1.0/24"
}
module "compute" {
  source = "../modules/compute"
  subnet_id = 
}