#!/bin/bash

# Color codes
R="\e[31m"
G="\e[32m"
Y="\e[33m"
N="\e[0m"

ARCH=amd64
PLATFORM=$(uname -s)_$ARCH

# Variables
ID=$(id -u)
TIMESTAMP=$(date +%F-%H-%M-%S)
LOGFILE="/tmp/$(basename $0)-$TIMESTAMP.log"

# Validation function
VALIDATE(){
    if [ $1 -ne 0 ]; then
        echo -e "$2...$R FAILED $N" | tee -a $LOGFILE
        exit 1
    else
        echo -e "$2...$G SUCCESS $N" | tee -a $LOGFILE
    fi
}

# Root access check (Must be first)
if [ $ID -ne 0 ]; then
    echo -e "$R ERROR: Please run this script with root access $N" | tee -a $LOGFILE
    exit 1
else
    echo "You are root user." | tee -a $LOGFILE
fi

echo "Script started executing at $TIMESTAMP" &> $LOGFILE


sudo rm -f /etc/yum.repos.d/docker.com.repo 

sudo dnf clean all

# Installing Docker
sudo dnf -y install dnf-plugins-core &>> $LOGFILE
VALIDATE $? "Installed dnf plugin"

sudo dnf config-manager --add-repo https://download.docker.com/linux/rhel/docker-ce.repo &>> $LOGFILE
VALIDATE $? "Added docker repo"

sudo dnf install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y &>> $LOGFILE
VALIDATE $? "Installed docker components"

# Start and enable Docker
systemctl start docker &>> $LOGFILE
VALIDATE $? "Started docker"

systemctl enable docker &>> $LOGFILE
VALIDATE $? "Enabled docker"

# Add user to group
sudo usermod -aG docker ec2-user &>> $LOGFILE
sudo newgrp docker
VALIDATE $? "Added ec2-user to docker group"

echo -e "$Y Please logout and login again for Docker group changes to take effect $N"

# Kubectl Installation
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl" &>> $LOGFILE

VALIDATE $? "Downloaded kubectl"

sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl &>> $LOGFILE

VALIDATE $? "Installed kubectl components"

chmod +x kubectl 

mv kubectl /usr/local/bin/kubectl

VALIDATE $? "Kubectl installation"

# eksctl installation
curl -sLO "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_$PLATFORM.tar.gz"

tar -xzf eksctl_$PLATFORM.tar.gz -C /tmp && rm eksctl_$PLATFORM.tar.gz

sudo mv /tmp/eksctl /usr/local/bin