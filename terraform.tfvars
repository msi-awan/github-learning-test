environment_apps = "PROD"
cidr_vpc         = "10.0.0.0/16"

ip_subnet_public_a  = "10.0.1.0/24"
ip_subnet_public_b  = "10.0.2.0/24"
ip_subnet_private_a = "10.0.3.0/24"
ip_subnet_private_b = "10.0.4.0/24"

tags_general = {
  Createby    = "TerraformManaged"
  Environment = "prod"
  Application = "application-a"
  Owner       = "irfanf"
}
