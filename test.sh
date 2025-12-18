#!/bin/bash

# Log 
exec > /var/log/user-data.log 2>&1

# Update the ubuntu Machine
sudo apt update -y

# Install Node.js on the machine
sudo apt install nodejs -y

# Install npm on the machine 
sudo apt install npm -y

# Clone the repository
git clone -b test https://github.com/Nash-123/HLD.git /home/ubuntu/project

# cd in the folder
cd /home/ubuntu/project

# Install Packages
sudo npm install

#Turn on the server
sudo npx pm2 start index.js
