#!/bin/bash
echo "===== TechNova Server Report ====="
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo
echo "--- Disk Usage ---"
df -h /
echo
echo "--- Listing of /srv/technova ---"
ls -lR /srv/technova
