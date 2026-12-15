resource "aws_s3_bucket" "my_bucket" {
  bucket = "${var.my-env}-omshankar-terraform-practice-2026-om"

  tags = {
    Name = "${var.my-env}-omshankar-terraform-practice-2026-om"
    environment = var.my-env
  }
}