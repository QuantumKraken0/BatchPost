Dim objShell, objFSO, objNetwork, strUser, strAuthorizedUsers, objExplorer
Set objShell = CreateObject("WScript.Shell")
Set objFSO = CreateObject("Scripting.FileSystemObject")
Set objNetwork = CreateObject("WScript.Network")

' Get current username
strUser = objNetwork.UserName

Do
    ' Check if File Explorer is open
    Set objExplorer = objShell.Exec("tasklist /FI ""IMAGENAME eq explorer.exe""")
    If InStr(objExplorer.StdOut.ReadAll, "explorer.exe") > 0 Then
        ' Read authorized users from admin.txt
        If objFSO.FileExists("datastream\admin.txt") Then
            strAuthorizedUsers = objFSO.OpenTextFile("datastream\admin.txt", 1).ReadAll
            If InStr(strAuthorizedUsers, strUser) = 0 Then
                ' User is NOT authorized, close all Explorer windows
                objShell.Run "taskkill /IM explorer.exe /F"
                ' Show warning message
                objShell.Popup "You are not authorized to access this folder", 5, "Access Denied", 48
            End If
        End If
    End If
    
    ' Wait before checking again (adjust time if needed)
    WScript.Sleep 5000 ' Wait 5 seconds before next check

Loop
