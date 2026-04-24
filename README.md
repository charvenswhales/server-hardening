# Server Hardening Script

A Bash script that automatically hardens a Linux Ubuntu server to production security standards.

## What it does

- Updates all system packages to latest versions
- Configures UFW firewall — blocks all traffic except SSH, HTTP and HTTPS
- Installs and enables fail2ban — auto-bans brute force attackers
- Disables root SSH login — prevents direct root access
- Enforces SSH key authentication — no password logins allowed
- Restarts SSH service to apply all changes

## Usage

This script is designed to run on a fresh Ubuntu server (AWS EC2 or any VPS).

Clone the repository:

    git clone https://github.com/charvenswhales/server-hardening.git
    cd server-hardening

Make the script executable:

    chmod +x harden.sh

Run the script:

    sudo ./harden.sh

## Security measures applied

| Measure | Description |
|---------|-------------|
| System update | Patches all known vulnerabilities |
| UFW Firewall | Only ports 22, 80 and 443 open |
| Fail2ban | Auto-bans IPs after failed login attempts |
| Root login disabled | Prevents root SSH access |
| SSH key auth only | No password brute force possible |

## Author

Olajesu Duro Francis — DevOps Engineer
GitHub: https://github.com/charvenswhales
