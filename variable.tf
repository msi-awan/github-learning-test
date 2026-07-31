variable "environment_apps" {
  description = "The Application Environment SDLC"
}

variable "cidr_vpc" {
  description = "This is IP Range for VPC Production"
}

variable "ip_subnet_public_a" {
}
variable "ip_subnet_public_b" {
}
variable "ip_subnet_private_a" {
}
variable "ip_subnet_private_b" {
}

variable "tags_general" {
  type = map(string)

}
