resource "aws_s3_bucket" "my_bucket" {
  bucket = "omshankar-terraform-practice-2026-om"

  tags = {
    Name = "omshankar-terraform-practice-2026-om"
  }
}