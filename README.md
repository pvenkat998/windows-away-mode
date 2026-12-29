# Windows Away Mode helper

A small PowerShell script that requests Windows Away Mode for background media work.

## What it does

`AwayMode.ps1` calls `SetThreadExecutionState` with `ES_CONTINUOUS`, `ES_SYSTEM_REQUIRED`, and `ES_AWAYMODE_REQUIRED`. While the script is running, Windows handles sleep requests by entering Away Mode: the display can turn off while the system continues running background work and network services.

This is **not true S3 sleep**. The PC remains operational and uses power. Away Mode is intended for media recording/distribution workloads; behavior can vary by Windows version, power policy, and hardware, so test it on your system.

## Run

Open Windows PowerShell in this folder and run:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\AwayMode.ps1
```

Keep the process running before selecting **Start > Power > Sleep**. Stop the helper with `Ctrl+C` or by closing its PowerShell process. The script clears its execution-state request when it exits normally.

For automatic startup, create a Task Scheduler task triggered **At log on**, configured to **Run only when the user is logged on**, with an action that runs the same command. The helper must remain running for Away Mode to be requested.
