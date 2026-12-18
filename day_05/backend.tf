terraform {
  backend "s3" {
    bucket       = "s3-buck-0169"
    key          = "terraform.tfstate"
    region       = "ap-southeast-2"
    use_lockfile = true
  }
}