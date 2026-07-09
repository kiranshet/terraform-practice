data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

module "webserver" {
  source = "./modules/ec2"

  instance_name = "Terraform-Module-EC2"
  instance_type = "t3.micro"
  ami           = data.aws_ami.amazon_linux.id
}
