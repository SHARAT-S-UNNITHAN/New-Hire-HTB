$out = "C:\IT\reg_out.txt"
"=== net accounts ===" | Out-File $out -Encoding ascii
net accounts | Out-File $out -Append -Encoding ascii
"=== AlwaysInstallElevated ===" | Out-File $out -Append -Encoding ascii
reg query "HKLM\SOFTWARE\Policies\Microsoft\Windows\Installer" /v AlwaysInstallElevated 2>&1 | Out-File $out -Append -Encoding ascii
reg query "HKCU\SOFTWARE\Policies\Microsoft\Windows\Installer" /v AlwaysInstallElevated 2>&1 | Out-File $out -Append -Encoding ascii
"=== SQL registry values with Account/Password/User ===" | Out-File $out -Append -Encoding ascii
Get-ChildItem "HKLM:\SOFTWARE\Microsoft\Microsoft SQL Server" -Recurse -ErrorAction SilentlyContinue | ForEach-Object {
  $p = Get-ItemProperty $_.PSPath -ErrorAction SilentlyContinue
  if ($p) {
    $p.PSObject.Properties | Where-Object { $_.Name -match 'Account|Password|User' } | ForEach-Object {
      "$($_.Name) = $($_.Value)   [KEY: $($p.PSPath)]" | Out-File $out -Append -Encoding ascii
    }
  }
}
"=== Service key MSSQL ===" | Out-File $out -Append -Encoding ascii
reg query "HKLM\SYSTEM\CurrentControlSet\Services\MSSQL`$SQLEXPRESS" 2>&1 | Out-File $out -Append -Encoding ascii
"=== Panther / unattend ===" | Out-File $out -Append -Encoding ascii
cmd /c dir C:\Windows\Panther /b /a 2>&1 | Out-File $out -Append -Encoding ascii
cmd /c type C:\Windows\Panther\Unattend.xml 2>&1 | Out-File $out -Append -Encoding ascii
cmd /c type C:\Windows\Panther\Unattend\Unattend.xml 2>&1 | Out-File $out -Append -Encoding ascii
cmd /c type C:\Windows\System32\Sysprep\unattend.xml 2>&1 | Out-File $out -Append -Encoding ascii
cmd /c type C:\unattend.xml 2>&1 | Out-File $out -Append -Encoding ascii
"=== RegBack ===" | Out-File $out -Append -Encoding ascii
cmd /c dir C:\Windows\System32\config\RegBack /a 2>&1 | Out-File $out -Append -Encoding ascii
