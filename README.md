*This project has been created as part of the 42 curriculum by <hrabh>.*

# Born2beRoot

## Description

Born2beRoot is a system administration project from the 42 curriculum.
Its objective is to introduce virtualization and Linux system administration by setting up a secure server from scratch using strict rules.

The project focuses on understanding operating system fundamentals, security mechanisms, user and permission management, services configuration, and best practices for server hardening.

---

## Operating System Choice

### Chosen Operating System: Debian

Debian was chosen as the operating system for this project because it is stable, lightweight, and well-documented. It is widely used for servers and is recommended for beginners in system administration.

### Debian vs Rocky Linux

| Aspect            | Debian          | Rocky Linux        |
|-------------------|--------------------------------------|
| Target            | General-purpose | Enterprise         |
| Package manager   | apt / aptitude  | dnf                |
| Security system   | AppArmor        | SELinux            |
| Learning curve    | Easier          | More complex       |
| Community support | Very large      | Enterprise-focused |

## Security Systems Comparison

### AppArmor vs SELinux

| Aspect        | AppArmor   | SELinux |
|---------------|------------|----------|
| Policy type   | Path-based | Label-based |
| Configuration | Simpler    | More complex |
| Default usage | Debian     | Rocky Linux |
| Flexibility   | Moderate   | Very high |

**Choice:** AppArmor  
AppArmor is enabled at startup and provides effective security while remaining easier to configure and understand.

## Firewall Comparison

### UFW vs firewalld
_________________________________________________
| Aspect          | UFW           | firewalld   |
|-----------------|---------------|-------------|
| Ease of use     | Very easy     | Advanced    |
| Rule management | Simple        | Zone-based  |
| Default OS      | Debian/Ubuntu | Rocky Linux |

UFW is a simple firewall tool mainly used on Debian-based systems, while firewalld is more advanced and zone-based, commonly used on Rocky Linux. Firewalld allows dynamic rule changes without restarting the firewall.

**Choice:** UFW  
UFW was chosen for its simplicity and clarity. **4242 (SSH)** is open.

---

## Virtualization Tool Comparison

### VirtualBox vs UTM

| Aspect            | VirtualBox       | UTM 
|-------------------|------------------|-------
| Platforms         | Cross-platform   | macOS 
| 42 recommendation | Yes              | Alternative
| Disk format       | .vdi             | .qcow2 

**Choice:** VirtualBox  
VirtualBox is officially recommended by 42 and fully compatible with the project requirements.

---

## System Design Choices

### Disk Partitioning
- Logical Volume Manager (LVM) used
- At least two encrypted partitions
- Separate partitions for system stability and security

### User Management
- Root SSH login disabled
- A dedicated user with sudo privileges created
- User belongs to `user42` and `sudo` groups

### Password Policy
- Password expiration every 30 days
- Minimum length: 10 characters
- Uppercase, lowercase, and numeric characters required
- No username in password
- Warning 7 days before expiration

### Sudo Configuration
- Maximum 3 authentication attempts
- Custom error message
- All sudo commands logged in `/var/log/sudo/`
- TTY mode enabled
- Restricted PATH environment

---

## Services Installed

### SSH
- Port: 4242
- Root login disabled
- Secure access enforced

### MariaDB(Bonus Service)
MariaDB is an open-source relational database management system and a community-developed fork of MySQL.
It is used to store, manage, and retrieve structured data efficiently and securely.

**Why MariaDB?**
- Open-source and widely adopted
- High performance and reliability
- Fully compatible with MySQL
- Commonly used in production environments

## lighttpd (Bonus Service)
lighttpd is a lightweight and high-performance web server designed for speed and low resource usage.
It is well-suited for small to medium servers and works efficiently with dynamic content through PHP.

**lighttpd?**
- Very low memory and CPU usage
- Fast and efficient for web services
- Simple configuration
- Suitable for minimal server setups

### php(Bonus Service)
PHP is a server-side scripting language mainly used for creating dynamic web pages and web applications.
It is commonly used together with web servers like lighttpd and databases like MariaDB.

**Why php?**
- Widely used for web development
- Easy to integrate with databases
- Large ecosystem and community support
- Essential for dynamic websites such as WordPress

### Fail2ban (Bonus Service)

Fail2ban was installed as an additional security service.
It monitors authentication logs and automatically bans IP addresses that show malicious behavior such as repeated failed login attempts, especially against SSH.

**Why Fail2ban?**
- Improves server security
- Protects against brute-force attacks
- Commonly used in real production servers

---

## Monitoring Script

A bash script (`monitoring.sh`) was created to display system information every 10 minutes using `wall`, including:
- OS architecture and kernel version
- CPU and vCPU count
- RAM and disk usage
- CPU load
- Last reboot time
- LVM status
- Active connections
- Logged-in users
- Network information
- Number of sudo commands executed

---

## Instructions

### Installation
No compilation is required.
The project consists of configuring a Debian virtual machine.
All required services and tools were installed and configured using the default system package manager.
### Execution
- Start the virtual machine
- Login with the configured user
- The monitoring script runs automatically every 10 minutes via cron

---

## Resources

### References
- Debian Official Documentation
- Linux man pages (`man sudo`, `man sshd`, `man ufw`, `man fail2ban`)
- 42 Born2beRoot subject PDF

### AI Usage

AI tools were used only for:
- Understanding theoretical concepts (Linux security, AppArmor, UFW)
- Comparing technologies (Debian vs Rocky, AppArmor vs SELinux)
- Structuring the README file

All system configurations, scripts, and commands were manually implemented, tested, and understood by the student.

---

## Conclusion

This project provided a strong foundation in Linux system administration, virtualization, security hardening, and server management while following strict rules and best practices.
