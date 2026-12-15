resource "aws_key_pair" "deployer" {
  key_name   = "my-key-pair"
  public_key = file("C:\\Users\\princ\\Downloads\\terraform-practice\\terra-key.pub")
}   

resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}


resource "aws_security_group" "my_security_group" {
  name        = "my-security-group"
  description = "Allow SSH and HTTP traffic"
  vpc_id      = aws_default_vpc.default.id #interpolation

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]     
    }   

    egress {
    from_port   = 0     
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]     
    }   
}

resource "aws_instance" "my_instance" {
  ami           = "ami-03db9d0d2480429f1"
  instance_type = "t3.micro"
  key_name      = aws_key_pair.deployer.key_name
  security_groups = [aws_security_group.my_security_group.name] #interpolation

  tags = {
    Name = "MyInstance"
  }
}
