data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_key_pair" "deployer_key" {
  key_name   = "deployer_key"
  public_key = file("~/.ssh/my_instance_keys.pub")
}

resource "aws_instance" "web_server" {
  ami           = data.aws_ami.ubuntu.id
  count = 1
  instance_type = var.instance_type

  key_name = aws_key_pair.deployer_key.key_name

  vpc_security_group_ids = [aws_security_group.allow_ssh.id]

  user_data = templatefile("${path.module}/scripts/install_app.sh", {
    env_name = var.environment
  })

  tags = {
    Name = "${var.environment}-web-server-${count.index + 1}"
    Environment = var.environment
  }
}

#terraform apply -replace="aws_instance.web_server[0]"



