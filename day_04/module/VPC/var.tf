variable "project" {
    default = "CBZ"
}

variable "env" {
    default = "dev"
}

variable "vpc_cidr" {
    default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
    default = "10.0.0.0/20"
}

variable "private_subnet_cidr" {
    default = "10.0.16.0/20"
}
