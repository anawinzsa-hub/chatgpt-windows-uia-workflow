# Portable read-only candidate. Adapt only after verifying target identity.
[CmdletBinding()]
param(
 [Parameter(Mandatory=$true)][long]$WindowHandle,
 [Parameter(Mandatory=$true)][ValidateNotNullOrEmpty()][string]$ProcessName,
 [Parameter(Mandatory=$true)][ValidateNotNullOrEmpty()][string]$DocumentName,
 [Parameter(Mandatory=$true)][ValidateNotNullOrEmpty()][string]$ComposerClassPrefix,
 [Parameter(Mandatory=$true)][ValidateNotNullOrEmpty()][string]$SendButtonName,
 [Parameter(Mandatory=$true)][AllowEmptyString()][string]$EmptyPlaceholder
)
$ErrorActionPreference='Stop'
Add-Type -AssemblyName UIAutomationClient,UIAutomationTypes
$w=[System.Windows.Automation.AutomationElement]::FromHandle([IntPtr]$WindowHandle)
if($null -eq $w){throw 'WINDOW_NOT_FOUND'}
$p=Get-Process -Id $w.Current.ProcessId -ErrorAction Stop
if($p.ProcessName -ne $ProcessName){throw 'WRONG_APP'}
if($p.SessionId -ne (Get-Process -Id $PID).SessionId){throw 'SESSION_MISMATCH'}
$a=$w.FindAll([System.Windows.Automation.TreeScope]::Descendants,[System.Windows.Automation.Condition]::TrueCondition)
$docs=@(); $edits=@(); $buttons=@(); $unread=0
foreach($e in $a){try{
 $n=$e.Current.Name; $t=$e.Current.ControlType.ProgrammaticName
 if($t -eq 'ControlType.Document' -and $n -ceq $DocumentName){$docs+=$e}
}catch{$unread++}}
if($docs.Count -eq 1){
 $nodes=$docs[0].FindAll([System.Windows.Automation.TreeScope]::Descendants,[System.Windows.Automation.Condition]::TrueCondition)
 foreach($e in $nodes){try{
  $n=$e.Current.Name;$t=$e.Current.ControlType.ProgrammaticName
  if($t -eq 'ControlType.Edit' -and $e.Current.ClassName.StartsWith($ComposerClassPrefix) -and !$e.Current.IsOffscreen -and $e.Current.IsEnabled){$edits+=$e}
  if($t -eq 'ControlType.Button' -and $n -ceq $SendButtonName -and !$e.Current.IsOffscreen){$buttons+=$e}
 }catch{$unread++}}
}
$ready=$false;$valueKind='UNKNOWN';$sendEnabled=$null
if($docs.Count -eq 1 -and $edits.Count -eq 1 -and $buttons.Count -eq 1 -and $unread -eq 0){
 $vp=$edits[0].GetCurrentPattern([System.Windows.Automation.ValuePattern]::Pattern)
 $v=$vp.Current.Value.TrimEnd([char]10,[char]13)
 $valueKind=if($v -eq ''){'EMPTY'}elseif($v -ceq $EmptyPlaceholder){'KNOWN_PLACEHOLDER'}else{'NONEMPTY_OR_UNKNOWN'}
 $sendEnabled=$buttons[0].Current.IsEnabled
 $ready=($valueKind -in @('KNOWN_PLACEHOLDER','EMPTY')) -and !$sendEnabled -and !$vp.Current.IsReadOnly
}
[pscustomobject]@{state=if($ready){'READY_CANDIDATE'}else{'HOLD_NO_SEND'};app=$p.ProcessName;pid=$p.Id;sessionId=$p.SessionId;windowHandle=$WindowHandle;exactDocuments=$docs.Count;composerCandidates=$edits.Count;sendCandidates=$buttons.Count;unreadNodes=$unread;composerValueKind=$valueKind;sendEnabled=$sendEnabled;hostIdleVerified=$false;stableHostIdVerified=$false;observedUtc=[DateTime]::UtcNow.ToString('o');readOnly=$true;maySend=$false;mayWake=$false}|ConvertTo-Json -Compress
