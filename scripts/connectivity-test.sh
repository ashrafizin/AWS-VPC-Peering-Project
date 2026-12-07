
#!/bin/bash

# AWS VPC Peering Connectivity Test

echo "================================"
echo " AWS VPC Peering Test"
echo "================================"

APP_A="10.10.2.10"
APP_B="10.20.1.10"

echo ""
echo "Testing connectivity from App-A to App-B..."

ping -c 4 "$APP_B"

echo ""
echo "Testing completed."
