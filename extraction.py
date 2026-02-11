#!/usr/bin/env python3
# EXTRACTS: Open ports + services worth exploiting
# Input: nmap scan file → Output: clean list of target:port/service

import sys
import re
import os

if len(sys.argv) != 5:
    print("❌ Usage: python3 extraction.py <scan_file> <output_file> <IP> <track_type>")
    print("Example usage: python3 extraction.py path/to/scan.txt path/to/exploitable.txt <ip addr> 'fast'")
    sys.exit(1)

scan_file, output_file, ip, track_type = sys.argv[1:5]
print(f"[EXTRACT {track_type.upper()}] Processing {scan_file}...")

# Read nmap output
with open(scan_file, 'r') as f:
    content = f.read()

# MAC pattern to hide it to
mac_clean = re.sub(r'(?:[0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}', "<MAC>", content)

# Hide IP and MAC(if there) in output
content_clean = mac_clean.replace(ip, '<IP>')

# Find open ports + services: "80/tcp open  http"
port_pattern = r'(\d+)/(\S+)\s+open\s+(\S+)'
ports = re.findall(port_pattern, content_clean, re.MULTILINE)
print(ports)

exploitable_services = "scripts.txt"

with open(exploitable_services, 'r') as f:
    exploits = f.readlines()

exploitable = []
for port, protocol, service in ports:
    print(f"  ✅ TARGET: {ip}:{port}/{protocol} {service}")
    for exploit in exploits:
        exploit = exploit.replace(r'.nse(\s+)', ".nse")
        if service.lower() in exploit:
            exploitable.append(f"{port}/{protocol} {service} -> {exploit}")
            print(f"EXPLOIT: {ip}:{port} {service} -> {exploit.strip()}")

print(f"[EXTRACT {track_type.upper()}] Found {len(exploitable)} nmap exploits.")

# Save: cleaned scan + port list
with open(output_file, 'w') as f:
    f.write(content_clean)
    f.write("\n\n" + "="*50 + "\n")
    f.write(f"## EXPLOITABLE PORTS ({track_type.upper()}): {ip} \n")
    for port_info in exploitable:
        f.write(f"{port_info}")

print(f"[EXTRACT {track_type.upper()}] Saved to {output_file}")
