# Log Parser Script

This project contains a simple **Bash log parser** that helps analyze Rails-style logs.

The script performs two tasks:
1. **Finds the request which took the longest time** and prints both the `Started` and `Completed` lines for that request.
2. **Lists unique endpoints with their hit counts**, ignoring query parameters (e.g., `/user?id=2` → `/user`).

---

## 📂 Files
- `log-parser.sh` → Main script
- `results.txt` → Output file generated when the script runs

---

## ▶️ How to Run

1. Make the script executable (first time only):
   chmod +x log-parser.sh
Run the script with a log file:
./log-parser.sh ./logfile.log

The script will:
Print results on the console
Save results into results.txt in the same directory