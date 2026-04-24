#!/bin/bash

# Server Hardening Script
# Author: Olajesu Duro Francis
# Description: Automatically hardens a Linux Ubuntu server

set -e

echo "================================"
echo " Server Hardening Script"
echo " By Olajesu Duro Francis"
echo "================================"
echo ""

# Step 1 - Update the system
echo "[1/6] Updating system packages..."
sudo apt update -y && sudo apt upgrade -y
echo "✓ System updated!"
echo ""

# Step 2 - Set up UFW Firewall
echo "[2/6] Configuring UFW Firewall..."
sudo apt install ufw -y
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow ssh
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw --force enable
echo "✓ Firewall configured!"
echo ""

# Step 3 - Install fail2ban
echo "[3/6] Installing fail2ban..."
sudo apt install fail2ban -y
sudo systemctl enable fail2ban
sudo systemctl start fail2ban
echo "✓ Fail2ban installed and running!"
echo ""

# Step 4 - Disable root login
echo "[4/6] Disabling root SSH login..."
sudo sed -i 's/PermitRootLogin yes/PermitRootLogin no/' /etc/ssh/sshd_config
sudo sed -i 's/#PermitRootLogin/PermitRootLogin/' /etc/ssh/sshd_config
echo "✓ Root login disabled!"
echo ""

# Step 5 - Disable password authentication
echo "[5/6] Enforcing SSH key authentication..."
sudo sed -i 's/#PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config
echo "✓ Password authentication disabled!"
echo ""

# Step 6 - Restart SSH service
echo "[6/6] Restarting SSH service..."
sudo systemctl restart sshd
echo "✓ SSH service restarted!"
echo ""

echo "================================"
echo " Server hardening complete!"
echo " Your server is now secured."
echo "================================"
