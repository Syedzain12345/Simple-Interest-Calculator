
#!/bin/bash

echo "================================"
echo "     SIMPLE INTEREST CALCULATOR"
echo "================================"

# Get input from user
read -p "Enter Principal Amount: " principal
read -p "Enter Rate of Interest (%): " rate
read -p "Enter Time Period (Years): " time

# Validate inputs
if ! [[ "$principal" =~ ^[0-9]+([.][0-9]+)?$ ]] ||
   ! [[ "$rate" =~ ^[0-9]+([.][0-9]+)?$ ]] ||
   ! [[ "$time" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
    echo "Error: Please enter valid positive numbers."
    exit 1
fi

# Calculate Simple Interest and Total Amount
awk -v p="$principal" -v r="$rate" -v t="$time" '
BEGIN {
    si = (p * r * t) / 100
    total = p + si

    printf "\nSimple Interest = %.2f\n", si
    printf "Total Amount = %.2f\n", total
}'
