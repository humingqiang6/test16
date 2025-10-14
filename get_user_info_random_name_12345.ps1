# PowerShell脚本：获取当前用户信息并保存到文件
# 此脚本应在Windows PowerShell中运行

# 获取当前用户信息
$userInfo = Get-WMIObject -class Win32_ComputerSystem | Select-Object Username

# 输出到控制台
Write-Host "当前用户信息:"
$userInfo

# 将信息保存到一个随机命名的文件中
# 生成一个随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".txt"
$userInfo | Out-File -FilePath $randomFileName

Write-Host "用户信息已保存到文件: $randomFileName"
