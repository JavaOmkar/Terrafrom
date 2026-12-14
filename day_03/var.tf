variable "image_id" {
  default = "ami-0b987af074c2b722b"
}
variable "instance_type" {
  default = "t3.micro"
}
variable "key_name" {
  default = "id_gauri"
}
variable "env" {
  default = "dev"
}
variable "vpc_id" {
  default = "vpc-06293279d318e5588"
}
variable "subnets" {
  default = ["subnet-07bbd9cc62828cd5b", "subnet-0b2d23cb4b1275ee7"]
}
variable "availability_zones" {
  default = ["ap-southeast-2a", "ap-southeast-2b", "ap-southeast-2c"]
}