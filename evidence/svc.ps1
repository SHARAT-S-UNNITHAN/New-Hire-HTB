$out = "C:\IT\svc_out.txt"
"=== services with sysadmin or unquoted spaced path ===" | Out-File -FilePath $out -Encoding ascii
Get-ChildItem HKLM:\SYSTEM\CurrentControlSet\Services -ErrorAction SilentlyContinue | ForEach-Object {
  $p = Get-ItemProperty $_.PSPath -ErrorAction SilentlyContinue
  if ($p.ImagePath) {
    $img = [string]$p.ImagePath
    if (($img -match 'sysadmin') -or (($img -notmatch '^\s*"') -and ($img -match ' '))) {
      "NAME=$($_.PSChildName) USER=$($p.ObjectName) START=$($p.Start) IMAGE=$img" | Out-File -FilePath $out -Append -Encoding ascii
    }
  }
}
"=== service accounts ===" | Out-File -FilePath $out -Append -Encoding ascii
Get-ChildItem HKLM:\SYSTEM\CurrentControlSet\Services -ErrorAction SilentlyContinue | ForEach-Object {
  $p = Get-ItemProperty $_.PSPath -ErrorAction SilentlyContinue
  if ($p.ObjectName) { "$($_.PSChildName) : $($p.ObjectName)" }
} | Sort-Object -Unique | Out-File -FilePath $out -Append -Encoding ascii
