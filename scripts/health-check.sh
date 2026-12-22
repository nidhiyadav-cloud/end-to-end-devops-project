#!/bin/bash

echo "===== SERVER HEALTH CHECK ====="

echo "Hostname: $(hostname)"
echo "Date: $(date)"

echo "===== CPU LOAD ====="
uptime

echo "===== MEMORY USAGE ====="
free -h

echo "===== DISK USAGE ====="
df -h /

echo "===== SERVICE STATUS ====="

for service in docker jenkins
do
    if systemctl is-active --quiet "$service"
    then
        echo "$service is running"
    else
        echo "$service is not running"
    fi
done

echo "===== APPLICATION STATUS ====="

if curl -fs --max-time 5 "http://$(minikube ip):30081" > /dev/null
then
    echo "Application is running"
else
    echo "Application is not accessible"
fi

echo "===== HEALTH CHECK COMPLETED ====="
