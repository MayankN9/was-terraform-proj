#!/bin/bash

apt-get update -y

# enable apache repo
add-apt-repository universe -y
apt-get update -y

# install apache
apt-get install -y apache2

# install aws cli (Ubuntu 24.04 way)
snap install aws-cli --classic

# fetch instance id
INSTANCE_ID=$(curl -s http://169.254.169.254/latest/meta-data/instance-id)

cat <<EOF > /var/www/html/index.html
<h1 style="color:green;">Terraform Project Server 1</h1>
<h2>Instance ID: $INSTANCE_ID</h2>
<p>Welcome to CloudChamp's Channel</p>
EOF

systemctl start apache2
systemctl enable apache2