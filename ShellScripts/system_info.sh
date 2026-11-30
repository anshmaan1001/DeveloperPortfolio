#!/bin/bash
echo "===== SYSTEM INFORMATION ====="
echo "User: $(whoami)"
echo "Current directory: $(pwd)"
echo "Date: $(date)"
echo "Operating system:"
uname -s
echo "Kernel:"
uname -r
