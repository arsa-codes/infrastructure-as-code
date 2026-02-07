provider "aws" {
  region = var.aws_region
}

# Groupe de sécurité (Firewall)
resource "aws_security_group" "web_sg" {
  name        = "web-server-sg"
  description = "Allow HTTP and SSH inbound traffic"

  ingress {
    description = "HTTP from Internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH form Admin"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["1.2.3.4/32"] # IP restreinte pour la sécurité
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# L'instance (Serveur Virtuel)
resource "aws_instance" "web_server" {
  ami           = "ami-0c55b159cbfafe1f0" # Image Linux Amazon 2 (exemple)
  instance_type = var.instance_type
  
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  tags = {
    Name = "Server-RNCP-Production"
    Environment = "Prod"
  }
}
