#!/bin/bash

set -e

echo "Updating system..."
sudo dnf update -y

echo "Installing Java 21..."
sudo dnf install -y java-21-openjdk java-21-openjdk-devel

echo "Verifying Java installation..."
java -version

echo "Installing wget and curl..."
sudo dnf install -y wget curl

echo "Adding Jenkins repository..."
sudo wget -O /etc/yum.repos.d/jenkins.repo https://pkg.jenkins.io/redhat-stable/jenkins.repo

echo "Importing Jenkins GPG key..."
sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key

echo "Installing Jenkins..."
sudo dnf install -y jenkins

echo "Reloading systemd..."
sudo systemctl daemon-reload

echo "Enabling Jenkins service..."
sudo systemctl enable jenkins

echo "Starting Jenkins..."
sudo systemctl start jenkins

echo "Checking Jenkins status..."
sudo systemctl status jenkins --no-pager

echo ""
echo "Jenkins Initial Admin Password:"
echo "--------------------------------"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword

echo ""
echo "Jenkins installation completed."
echo "Access Jenkins at:"
echo "http://<SERVER-IP>:8080"
