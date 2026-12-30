terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  alias  = "virginia"
  region = "us-east-1"
}

provider "aws" {
  alias  = "mumbai"
  region = "ap-south-1"
}

data "aws_ami" "ubuntu_virginia" {
  provider    = aws.virginia
  most_recent = true
  owners      = ["099720109477"]
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

data "aws_ami" "ubuntu_mumbai" {
  provider    = aws.mumbai
  most_recent = true
  owners      = ["099720109477"]
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }
}

resource "aws_instance" "virginia" {
  provider      = aws.virginia
  ami           = data.aws_ami.ubuntu_virginia.id
  instance_type = "t3.micro"
  tags = {
    Name = "tf-ec2-us-east-1"
  }
}

resource "aws_instance" "mumbai" {
  provider      = aws.mumbai
  ami           = data.aws_ami.ubuntu_mumbai.id
  instance_type = "t3.micro"
  tags = {
    Name = "tf-ec2-ap-south-1"
  }
}

output "virginia_public_ip" {
  value = aws_instance.virginia.public_ip
}

output "mumbai_public_ip" {
  value = aws_instance.mumbai.public_ip
}
