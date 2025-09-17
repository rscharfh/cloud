variable "vpc_paris_cidr" {
    description = "variable para la ip de la vpc de paris"
    type = string
    sensitive = false
}

#variable "public_subnet" {
#  description = "cidr de la public subnet"
#  type = string
#}
#
#variable "private_subnet" {
#  description = "cidr de la private subnet"
#  type = string
#}

variable  "subnets"{
    type = list(string)
    description = "lista de subnets"
}
variable "tags" {
    type = map
    description = "map para tags"
}

variable "ingres_cird" {
  
}