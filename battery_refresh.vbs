Option Explicit
On Error Resume Next
Dim shell, fso, root, batch, q, command, result
Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
root = fso.GetParentFolderName(WScript.ScriptFullName)
batch = fso.BuildPath(root, "battery_diagnostic.bat")
q = Chr(34)
command = q & shell.ExpandEnvironmentStrings("%ComSpec%") & q & " /d /s /c " & q & q & batch & q & " <nul" & q
result = shell.Run(command, 0, True)
WScript.Quit result
