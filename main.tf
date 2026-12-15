module "dev-app" {
  source = "./aws_infra"
  my-env = "dev"
  ami_id = "ami-03db9d0d2480429f1"
  instance_type = "t3.micro"
  instance_count = 1
}

module "stage-app" {
  source = "./aws_infra"
  my-env = "stage"
  ami_id = "ami-03db9d0d2480429f1"
  instance_type = "t3.small"
  instance_count = 2
}

module "prod-app" {
  source = "./aws_infra"
  my-env = "prod"
  ami_id = "ami-03db9d0d2480429f1"
  instance_type = "t8i.small"
  instance_count = 3
}   

