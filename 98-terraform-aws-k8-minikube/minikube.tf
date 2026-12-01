module "minikube" {
  source = "github.com/scholzj/terraform-aws-minikube"
  ami_image_id = data.aws_ami.redhat-9-ami-id.id 

  aws_region    = "us-east-1"
  cluster_name  = "Roboshop-Minikube"
  aws_instance_type = "t3.medium"
  ssh_public_key = "D:/softwares/keygeneration/devops-sshkey.pub"
  aws_subnet_id = "subnet-0d6b210bdda1a7483" 
  
  hosted_zone = "devopswitharun.online"
  hosted_zone_private = false

  tags = {
    Application = "Roboshop_MiniKube"
  }

  addons = [
      "https://raw.githubusercontent.com/scholzj/terraform-aws-minikube/master/addons/kubernetes-dashabord/init.sh",
      "https://raw.githubusercontent.com/scholzj/terraform-aws-minikube/master/addons/kubernetes-metrics-server/init.sh",
      "https://raw.githubusercontent.com/scholzj/terraform-aws-minikube/master/addons/external-dns/init.sh",
      "https://raw.githubusercontent.com/scholzj/terraform-aws-minikube/master/addons/kubernetes-nginx-ingress/init.sh"
  ]
}

