module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"

  name = "workstation-Minikube"
  ami = data.aws_ami.redhat-9-ami-id.id

  instance_type = "t3.medium"
  monitoring    = true
  subnet_id     = "subnet-0d6b210bdda1a7483"
  vpc_security_group_ids = [ aws_security_group.allow_minikube.id ]
  user_data = file ("docker_kubectl_install.sh")

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}


resource "aws_security_group" "allow_minikube" {
  name        = "allow_minikube"
  description = "Allow TLS inbound traffic and all outbound traffic"
  #vpc_id      = aws_vpc.main.id

   ingress {
    description = "all ports allow"
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
   }

   egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]

   }

  tags = {
    Name = "allow_minikube"
  }
}


data "aws_ami" "redhat-9-ami-id" {
    most_recent = true
    owners      = ["973714476881"]

    filter {
        name   = "name"
        values = ["Redhat-9-DevOps-Practice"]
    }

    filter {
        name   = "root-device-type"
        values = ["ebs"]
    }

    filter {
        name   = "virtualization-type"
        values = ["hvm"]
    }
}