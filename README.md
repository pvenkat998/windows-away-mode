# Windows Away Mode helper

A small PowerShell script that requests Windows Away Mode for background media work.

## What it does

`AwayMode.ps1` calls `SetThreadExecutionState` with `ES_CONTINUOUS`, `ES_SYSTEM_REQUIRED`, and `ES_AWAYMODE_REQUIRED`. While the script is running, Windows handles sleep requests by entering Away Mode: the display can turn off while the system continues running background work and network services.

This is **not true S3 sleep**. The PC remains operational and uses power. Away Mode is intended for media recording/distribution workloads; behavior can vary by Windows version, power policy, and hardware, so test it on your system.

## Run without a PowerShell window

Double-click `RunAwayMode.vbs`. It starts `AwayMode.ps1` with the PowerShell window hidden. Keep the helper running before selecting **Start > Power > Sleep**; don't launch multiple copies.

## Start automatically at sign-in

Use Task Scheduler:

1. Create a task and set **Run only when the user is logged on**.
2. Add a trigger **At log on** for the account that should run the helper.
3. Add an action with **Program/script** set to `powershell.exe` and these arguments:

   ```text
   -NoProfile -NonInteractive -WindowStyle Hidden -ExecutionPolicy Bypass -File "C:\path\AwayMode.ps1"
   ```

   Replace `C:\path\AwayMode.ps1` with the full path to the script.
4. Enable the task. Keep it running for as long as Away Mode is needed.

To stop it, end the task in Task Scheduler; disable the task to prevent it from starting at the next sign-in.
