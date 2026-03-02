#!/bin/bash

echo "Updating system packages..."
sudo apt update

echo "Creating workspace directories..."
mkdir -p ~/workspace/secure_data
mkdir -p ~/workspace/logs

echo "Creating configuration file..."
touch ~/workspace/secure_data/config.cfg

echo "Setting permissions..."
chmod 640 ~/workspace/secure_data/config.cfg

echo "Installing Nginx web server..."
sudo apt install nginx -y

echo "Starting Nginx service..."
sudo systemctl start nginx

echo "Checking Nginx status..."
sudo systemctl status nginx

echo "Setup completed successfully!"
