/*
* VM resource with random name
*/
resource "aws_instance" "random_vm" {
  ami           = "ami-0c55b159cbfafe1d0" # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  key_name      = "my-key-pair" # Optional: if you want to specify a key pair

  tags = {
    Name = "vm-with-random-name"
  }
}