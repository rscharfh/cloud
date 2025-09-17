vpc_paris_cidr = "10.20.0.0/16"
#public_subnet = "10.20.0.0/24"
#private_subnet = "10.20.1.0/24"
subnets = ["10.20.0.0/24", "10.20.1.0/24"]
ingres_cird = "0.0.0.0/0"

tags = {
    "env" = "prueba"
    "owner" = "rodri"
    "IAC" = "deployed by terraform"
    "hola" = "adios"
}