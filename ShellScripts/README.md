# Q2 – CO2: Bash Automation Scripts

`hello.sh` prints a greeting. `system_info.sh` displays basic system details. `backup.sh` creates a timestamped compressed backup.

Run from repository root:
```bash
bash ShellScripts/hello.sh
bash ShellScripts/system_info.sh
mkdir -p demo_folder
echo "Practice file" > demo_folder/example.txt
bash ShellScripts/backup.sh demo_folder
```
Only back up folders you own or may access.
