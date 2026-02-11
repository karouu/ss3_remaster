#!/bin/bash

# Check if running as root
if [ "$EUID" -ne 0 ]; then
  echo "Error: Please run as root (or use 'sudo bash scriptname.sh')"
  exit 1
fi

echo "Applying AGGRESSIVE TCP Buffer tuning for High Latency (300ms+)..."

# 1. Enable BBR (Keep this, it's essential)
echo "net.core.default_qdisc = fq" > /etc/sysctl.conf
echo "net.ipv4.tcp_congestion_control = bbr" >> /etc/sysctl.conf

# 2. Increase System-wide Buffer Limits to 64MB
# Math: 1Gbps * 0.3s Latency = ~37.5MB. We set 64MB to provide headroom.
# This uses ~64MB of RAM per heavy connection, which fits easily in your 1GB free.
echo "net.core.rmem_max = 67108864" >> /etc/sysctl.conf
echo "net.core.wmem_max = 67108864" >> /etc/sysctl.conf

# 3. Optimize TCP Autotuning (Min, Default, Max)
# Increased 'Default' to 1MB to help connections start faster.
# Increased 'Max' to 64MB to allow full saturation.
echo "net.ipv4.tcp_rmem = 4096 1048576 67108864" >> /etc/sysctl.conf
echo "net.ipv4.tcp_wmem = 4096 1048576 67108864" >> /etc/sysctl.conf

# 4. Enable Window Scaling (Crucial for buffers > 64KB)
# Usually on by default, but we force it to be safe.
echo "net.ipv4.tcp_window_scaling = 1" >> /etc/sysctl.conf

# 5. Maintenance settings
echo "net.ipv4.tcp_slow_start_after_idle = 0" >> /etc/sysctl.conf
echo "net.ipv4.tcp_mtu_probing = 1" >> /etc/sysctl.conf

# Apply changes
sysctl -p

echo "============================================================"
echo "Aggressive Optimization Complete."
echo "Max Buffer Size: 64 MB (Previously 16 MB)"
echo "Target Speed:    1 Gbps+ @ 300ms Latency"
echo "============================================================"


# for lower server Memory config
# # Increase system-wide buffer limits
# echo "net.core.rmem_max = 16777216" >> /etc/sysctl.conf
# echo "net.core.wmem_max = 16777216" >> /etc/sysctl.conf

# # Increase TCP autotuning limits (Min, Default, Max)
# echo "net.ipv4.tcp_rmem = 4096 87380 16777216" >> /etc/sysctl.conf
# echo "net.ipv4.tcp_wmem = 4096 65536 16777216" >> /etc/sysctl.conf

# # Prevent TCP window collapse on idle (keeps connection snappy)
# echo "net.ipv4.tcp_slow_start_after_idle = 0" >> /etc/sysctl.conf

# # Apply changes
# sysctl -p