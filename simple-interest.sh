#!/usr/bin/env bash

set -euo pipefail

read -r -p "Enter Principal amount: " principal
read -r -p "Enter Rate of interest (% per year): " rate
read -r -p "Enter Time period (in years): " time

interest=$(awk -v p="$principal" -v r="$rate" -v t="$time" 'BEGIN {
  if (p < 0 || r < 0 || t < 0) {
    exit 1
  }
  printf "%.2f", (p * r * t) / 100
}')

total=$(awk -v p="$principal" -v si="$interest" 'BEGIN {
  printf "%.2f", p + si
}')

echo "Simple Interest: $interest"
echo "Total Amount:    $total"
