variable "name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "db_name" {
  type    = string
  default = "monitor"
}

variable "db_username" {
  type    = string
  default = "monitor"
}

variable "instance_class" {
  type    = string
  default = "db.t4g.micro"
}