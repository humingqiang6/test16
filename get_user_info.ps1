# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$userInfo = Get-ComputerInfo -Property "CsUserName", "CsDomain", "CsSystemName"

# 生成一个随机的文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".txt"

# 定义要保存信息的路径（当前目录）
$outputPath = Join-Path -Path "." -ChildPath $randomFileName

# 将用户信息输出到文件
"Computer System Information:" | Out-File -FilePath $outputPath
"System Name: $($userInfo.CsSystemName)" | Out-File -FilePath $outputPath -Append
"User Name: $($userInfo.CsUserName)" | Out-File -FilePath $outputPath -Append
"Domain: $($userInfo.CsDomain)" | Out-File -FilePath $outputPath -Append

Write-Host "User information has been saved to $outputPath"