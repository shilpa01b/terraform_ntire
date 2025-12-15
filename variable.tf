variable "aws_vpc" {
  type = object({
    cidr_block           = string
    instance_tenancy     = string
    enable_dns_hostnames = bool
    tags                 = map(string)
  })

}
variable "public_subnet_info" {
  type = list(object({
    cidr = string
    az   = string
    tags = map(string)
  }))
  description = "reffer here for public subnet"
}

variable "private_subnet_info" {
  type = list(object({
    cidr = string
    az   = string
    tags = map(string)
  }))
}

variable "web_security_group" {
  type = object({
    name        = string
    description = string
    inbound_rules = list(object({
      protocol    = string
      port        = number
      source      = string
      description = string
    }))
  })
}

variable "app_security_group" {
  type = object({
    name        = string
    description = string
    inbound_rules = list(object({
      protocol    = string
      port        = number
      source      = string
      description = string
    }))
  })
}
variable "db_security_group" {
  type = object({
    name        = string
    description = string
    inbound_rules = list(object({
      protocol    = string
      port        = number
      source      = string
      description = string
    }))
  })
}



