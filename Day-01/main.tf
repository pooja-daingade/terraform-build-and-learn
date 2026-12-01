resource "aws_instance" "example" {
  ami           = "ami-0006d86a657eb878a"
  instance_type = "t3.micro"
  subnet_id    = "subnet-08c95c078da632013"

  tags = { 
    Name = "HelloWorld"
  }
}
