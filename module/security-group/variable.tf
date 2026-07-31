variable "vpc_id" {
  type = string
}

variable "sg_name" {
  type = string
}

variable "sg_description" {
  type = string
}

variable "general_name" {
  type = string
}

variable "inbound_rules" {
  default = []
}

variable "outbound_rules" {
  default = []
}

