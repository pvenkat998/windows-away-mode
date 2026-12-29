$ErrorActionPreference = 'Stop'

Add-Type -TypeDefinition @'
using System.Runtime.InteropServices;

public static class PlexAwayModeNative
{
    [DllImport("kernel32.dll", SetLastError = true)]
    public static extern uint SetThreadExecutionState(uint flags);
}
'@

$executionStateContinuous = [uint32]2147483648
$executionStateSystemRequired = [uint32]0x00000001
$executionStateAwayModeRequired = [uint32]0x00000040
$flags = $executionStateContinuous -bor $executionStateSystemRequired -bor $executionStateAwayModeRequired

if ([PlexAwayModeNative]::SetThreadExecutionState($flags) -eq 0) {
    $errorCode = [Runtime.InteropServices.Marshal]::GetLastWin32Error()
    throw "SetThreadExecutionState failed with Win32 error $errorCode."
}

try {
    while ($true) {
        Start-Sleep -Seconds 60
    }
}
finally {
    if ([PlexAwayModeNative]::SetThreadExecutionState($executionStateContinuous) -eq 0) {
        $errorCode = [Runtime.InteropServices.Marshal]::GetLastWin32Error()
        Write-Error "Failed to clear Away Mode with Win32 error $errorCode."
    }
}
