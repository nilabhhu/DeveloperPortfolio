#!/usr/bin/env bash
# Author: Nilabh Roy (Roll No: 2601010139)
# Description: Prints a system information report (header, CPU, memory, top 3 processes, footer).

set -euo pipefail

echo "============================================================"
echo "System Information Report | Nilabh Roy | Roll No: 2601010139"
echo "Generated on: $(date)"
echo "============================================================"
echo ""

echo "--- CPU Information ---"
if command -v lscpu >/dev/null 2>&1; then
  lscpu | awk -F: '/Model name|CPU\(s\)/ {gsub(/^[ \t]+/, "", $2); print $1 ": " $2}'
elif [ -r /proc/cpuinfo ]; then
  model=$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)
  cores=$(grep -c '^processor' /proc/cpuinfo)
  echo "Model name: ${model:-Unknown}"
  echo "CPU(s): ${cores:-Unknown}"
elif command -v powershell.exe >/dev/null 2>&1; then
  powershell.exe -NoProfile -Command '$c = Get-CimInstance Win32_Processor; Write-Output ("Model name: " + $c.Name); Write-Output ("Cores / Logical: " + $c.NumberOfCores + " / " + $c.NumberOfLogicalProcessors)' | tr -d '\r'
else
  echo "CPU info unavailable"
fi
echo ""

echo "--- Memory Usage ---"
if command -v free >/dev/null 2>&1; then
  free -h | awk 'NR==2 {printf "Total: %s | Used: %s | Free: %s\n", $2, $3, $4}'
elif command -v powershell.exe >/dev/null 2>&1; then
  powershell.exe -NoProfile -Command '$os = Get-CimInstance Win32_OperatingSystem; $t = [math]::Round($os.TotalVisibleMemorySize/1MB,2); $f = [math]::Round($os.FreePhysicalMemory/1MB,2); $u = [math]::Round($t - $f,2); Write-Output ("Total: {0}Gi | Used: {1}Gi | Free: {2}Gi" -f $t, $u, $f)' | tr -d '\r'
else
  echo "Memory info unavailable"
fi
echo ""

echo "--- Top 3 Processes by CPU Usage ---"
if ps aux --sort=-%cpu >/dev/null 2>&1; then
  ps aux --sort=-%cpu | head -n 4
elif command -v powershell.exe >/dev/null 2>&1; then
  echo "Linux 'ps aux' in Git Bash does not expose %CPU; showing top 3 by CPU(s) via PowerShell:"
  powershell.exe -NoProfile -Command 'Get-Process | Sort-Object CPU -Descending | Select-Object -First 3 Name, Id, @{Name="CPU(s)";Expression={[math]::Round($_.CPU,2)}} | Format-Table -AutoSize | Out-String -Width 120' | tr -d '\r' | sed '/^[[:space:]]*$/d'
else
  ps aux | sort -rk 3 | head -n 4
fi
echo ""

echo "Report generated successfully."
