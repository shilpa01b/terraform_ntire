# For public and private subnet

locals {
  public_subnet  = length(var.public_subnet_info) > 0
  private_subnet = length(var.private_subnet_info) > 0
  anywhere       = "0.0.0.0/0"
}