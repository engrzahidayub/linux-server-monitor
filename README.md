# Linux Server Health Monitoring

A Bash-based Linux server monitoring project that collects basic system information, checks memory and disk utilization, and generates timestamped health reports.

## Project Overview

This project demonstrates practical Linux system administration and Bash scripting skills.

The script automatically collects essential server information and evaluates memory and disk utilization against predefined thresholds.

## Features

- Operating system identification
- Hostname detection
- Kernel version information
- System uptime monitoring
- Memory utilization monitoring
- Root filesystem disk utilization monitoring
- Basic health status evaluation
- Automatic report generation
- Timestamped report files

## Technologies Used

- Ubuntu Linux
- Bash Scripting
- Linux command-line utilities
- Git
- GitHub
- WSL2

## Project Structure

```text
linux-server-monitor/
├── health_check.sh
├── README.md
├── .gitignore
└── reports/
    └── Generated health reports
```

## Prerequisites

- Linux operating system or Ubuntu on WSL2
- Bash shell
- Standard Linux utilities: `free`, `df`, `awk`, `grep`, `cut`, and `tee`

## Installation

Clone the repository:

```bash
git clone https://github.com/engrzahidayub/linux-server-monitor.git
```

Navigate to the project directory:

```bash
cd linux-server-monitor
```

Make the script executable:

```bash
chmod +x health_check.sh
```

## Usage

Execute the monitoring script:

```bash
./health_check.sh
```

The script displays the monitoring report in the terminal and saves a timestamped copy inside the `reports/` directory.

## Health Monitoring Logic

The script uses an 80% utilization threshold.

| Resource | Condition | Status |
|---|---|---|
| Memory | Below 80% | HEALTHY |
| Memory | 80% or above | WARNING |
| Disk | Below 80% | HEALTHY |
| Disk | 80% or above | WARNING |

## Sample Output

```text
==================================
       LINUX SERVER HEALTH
==================================
Date: [System Date]
Hostname: [Hostname]
Operating System: Ubuntu
Kernel: [Kernel Version]
Uptime: [System Uptime]
----------------------------------
Memory Usage: [Usage]%
Disk Usage: [Usage]%
----------------------------------
Memory Status: HEALTHY
Disk Status: HEALTHY
==================================
Report generated successfully.
```

*Actual values depend on the monitored system.*

## Learning Outcomes

Through this project, I practised:

- Bash scripting fundamentals
- Linux system information commands
- File and directory management
- Linux executable permissions
- Conditional statements
- Command pipelines and text processing
- Automated report generation
- Git version control and GitHub repository management

## Future Improvements

- Configurable monitoring thresholds
- CPU utilization monitoring
- Logging and alert notifications
- Improved memory utilization calculations
- Automated periodic monitoring using cron

## Author

**Zahid Ayub**

GitHub: https://github.com/engrzahidayub

---

*This is a hands-on learning project developed to strengthen practical Linux administration and DevOps automation skills.*
