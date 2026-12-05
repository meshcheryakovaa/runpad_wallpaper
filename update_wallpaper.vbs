Option Explicit
Dim shell, fso, root, batch, logPath, cmd, result, q
Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
root = fso.GetParentFolderName(WScript.ScriptFullName)
batch = fso.BuildPath(root, "update_wallpaper.bat")
logPath = fso.BuildPath(shell.ExpandEnvironmentStrings("%TEMP%"), "runpad_wallpaper_update.log")
q = Chr(34)
cmd = q & shell.ExpandEnvironmentStrings("%ComSpec%") & q & " /d /s /c " & q & q & batch & q & " > " & q & logPath & q & " 2>&1 <nul" & q
result = shell.Run(cmd, 0, True)
WScript.Quit result
