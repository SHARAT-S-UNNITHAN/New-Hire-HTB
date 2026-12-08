$out = "C:\IT\find_out.txt"
"=== ini/config with SQLSVCPASSWORD or sysadmin ===" | Out-File -FilePath $out -Encoding ascii
Get-ChildItem "C:\Program Files\Microsoft SQL Server","C:\Program Files (x86)\Microsoft SQL Server" -Recurse -Force -Include *.ini,*.txt,*.log,*.xml,*.config -ErrorAction SilentlyContinue | Where-Object { $_.Length -lt 5000000 } | ForEach-Object {
  $m = Select-String -Path $_.FullName -Pattern "SQLSVCPASSWORD","sysadmin","SQLServiceAccount","SAPWD" -ErrorAction SilentlyContinue
  if ($m) { foreach ($x in $m) { "$($_.FullName):$($x.LineNumber): $($x.Line)" | Out-File -FilePath $out -Append -Encoding ascii } }
}
"=== ConfigurationFile.ini locations ===" | Out-File -FilePath $out -Append -Encoding ascii
Get-ChildItem "C:\Program Files","C:\Program Files (x86)","C:\SQL2025" -Recurse -Force -Filter "*ConfigurationFile.ini" -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName | Out-File -FilePath $out -Append -Encoding ascii
