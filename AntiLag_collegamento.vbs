' Installazione di Anti-Lag: configura un router e crea il collegamento sul desktop
Option Explicit
Dim fso, sh, cartella, hta, ico, nome, ip, id, fRouter, righe, riga, f, testo, re, lnk, aggiunti

Set fso = CreateObject("Scripting.FileSystemObject")
Set sh = CreateObject("WScript.Shell")
cartella = fso.GetParentFolderName(WScript.ScriptFullName)
hta = fso.BuildPath(cartella, "AntiLag.hta")
ico = fso.BuildPath(cartella, "AntiLag.ico")

If Not fso.FileExists(hta) Or Not fso.FileExists(ico) Then
    MsgBox "Metti AntiLag.hta e AntiLag.ico nella stessa cartella di questo file.", 48, "Anti-Lag"
    WScript.Quit
End If

aggiunti = 0
Do
nome = Pulisci(InputBox("Nome del router (per esempio MT3000 o Flint4)." & vbCrLf & "Serve un GL.iNet con SQM e firmware 4.9 o successivo:", "Anti-Lag", "Router"))
If nome = "" Then Exit Do
id = LCase(Replace(Replace(nome, " ", ""), "-", ""))
If id = "" Then Exit Do

aggiunti = 0
Do
    ip = Trim(InputBox("Indirizzo IP del router " & nome & ":", "Anti-Lag", Gateway()))
    If ip = "" Then WScript.Quit
    If IpValido(ip) Then Exit Do
    MsgBox "Indirizzo non valido. Esempio: 192.168.8.1", 48, "Anti-Lag"
Loop

' salva l'elenco dei router, sostituendo quello con lo stesso nome
fRouter = sh.ExpandEnvironmentStrings("%APPDATA%") & "\antilag_routers.txt"
righe = ""
If fso.FileExists(fRouter) Then
    Set f = fso.OpenTextFile(fRouter, 1)
    Do Until f.AtEndOfStream
        riga = f.ReadLine
        If riga <> "" And Split(riga & ";", ";")(0) <> id Then righe = righe & riga & vbCrLf
    Loop
    f.Close
End If
Set f = fso.CreateTextFile(fRouter, True)
f.Write righe & id & ";" & nome & ";" & ip & vbCrLf
f.Close

aggiunti = aggiunti + 1
If MsgBox("Router " & nome & " salvato. Vuoi aggiungerne un altro?", 36, "Anti-Lag") <> 6 Then Exit Do
Loop

' scrive nell'HTA il percorso completo dell'icona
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

testo = "Collegamento Anti-Lag creato sul desktop." & vbCrLf & _
        "Router aggiunti ora: " & aggiunti & ". Per aggiungerne altri, esegui di nuovo questo file."
If Not fso.FileExists(sh.ExpandEnvironmentStrings("%SystemRoot%\System32\OpenSSH\ssh.exe")) Then
    testo = testo & vbCrLf & vbCrLf & "Manca il Client OpenSSH: installalo da Funzionalita facoltative."
End If
MsgBox testo, 64, "Anti-Lag"

Function Pulisci(s)
    Dim r
    Set r = New RegExp
    r.Global = True
    r.Pattern = "[^A-Za-z0-9 \-]"
    Pulisci = Left(Trim(r.Replace(s, "")), 12)
End Function

Function IpValido(s)
    Dim r, p
    Set r = New RegExp
    r.Pattern = "^(\d{1,3}\.){3}\d{1,3}$"
    IpValido = False
    If Not r.Test(s) Then Exit Function
    For Each p In Split(s, ".")
        If CInt(p) > 255 Then Exit Function
    Next
    IpValido = True
End Function

' propone il gateway della rete attuale
Function Gateway()
    Dim wmi, a
    Gateway = "192.168.8.1"
    On Error Resume Next
    Set wmi = GetObject("winmgmts:\\.\root\cimv2")
    For Each a In wmi.ExecQuery("SELECT DefaultIPGateway FROM Win32_NetworkAdapterConfiguration WHERE IPEnabled=True")
        If Not IsNull(a.DefaultIPGateway) Then
            If IpValido(a.DefaultIPGateway(0)) Then Gateway = a.DefaultIPGateway(0)
        End If
    Next
End Function
