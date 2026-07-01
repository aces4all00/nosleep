Add-Type @'
using System;
using System.Runtime.InteropServices;
public class PreventSleep {
    [DllImport("kernel32.dll")]
    public static extern uint SetThreadExecutionState(uint esFlags);
}
'@

$ES_CONTINUOUS = [UInt32]'0x80000000'
$ES_SYSTEM_REQUIRED = [UInt32]'0x00000001'
$ES_DISPLAY_REQUIRED = [UInt32]'0x00000002'

function Start-PreventSleep {
    $null = [PreventSleep]::SetThreadExecutionState(
        $ES_CONTINUOUS -bor $ES_SYSTEM_REQUIRED -bor $ES_DISPLAY_REQUIRED
    )
    $infoMsg = 'Sleep disabled. Computer will not sleep due to inactivity until sleep enabled with Stop-PreventSleep.'
    Write-Information -MessageData $infoMsg -InformationAction Continue
}

function Stop-PreventSleep {
    $null = [PreventSleep]::SetThreadExecutionState(
        $ES_CONTINUOUS
    )
    $infoMsg = 'Sleep enabled.'
    Write-Information -MessageData $infoMsg -InformationAction Continue
}
