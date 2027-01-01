Set fso = CreateObject("Scripting.FileSystemObject")
Set sh = CreateObject("WScript.Shell")
cartella = fso.GetParentFolderName(WScript.ScriptFullName)
hta = fso.BuildPath(cartella, "AntiLag.hta")
ico = fso.BuildPath(cartella, "AntiLag.ico")

If Not fso.FileExists(hta) Or Not fso.FileExists(ico) Then
    MsgBox "Metti AntiLag.hta e AntiLag.ico nella stessa cartella di questo file.", 48, "Anti-Lag"
    WScript.Quit
End If

' scrive nell'HTA il percorso completo dell'icona (barra del titolo)
Set f = fso.OpenTextFile(hta, 1)
testo = f.ReadAll
f.Close
Set re = New RegExp
re.Pattern = "ICON=""[^""]*"""
testo = re.Replace(testo, "ICON=""" & ico & """")
Set f = fso.OpenTextFile(hta, 2)
f.Write testo
f.Close

Set lnk = sh.CreateShortcut(fso.BuildPath(sh.SpecialFolders("Desktop"), "Anti-Lag.lnk"))
lnk.TargetPath = sh.ExpandEnvironmentStrings("%SystemRoot%\System32\mshta.exe")
lnk.Arguments = Chr(34) & hta & Chr(34)
lnk.WorkingDirectory = cartella
lnk.IconLocation = ico & ",0"
lnk.Save

MsgBox "Collegamento Anti-Lag creato sul desktop.", 64, "Anti-Lag"
