#!/bin/bash

# Update packages
apt-get update -y

# Enable universe repo (for Ubuntu 24)
add-apt-repository universe -y
apt-get update -y

# Install Apache
apt-get install -y apache2

# Start + Enable Apache
systemctl start apache2
systemctl enable apache2

# ----- Get Instance ID using IMDSv2 -----
TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" \
  -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" \
  http://169.254.169.254/latest/meta-data/instance-id)

# ----- Create Web Page -----
cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
<title>Terraform Project</title>
<h1 style="color:green;">Terraform Project Server</h1>
<h2>Instance ID: $INSTANCE_ID</h2>
<p>This is a part of learning </p>
</html>
EOF 