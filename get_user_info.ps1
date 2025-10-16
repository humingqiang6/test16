# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$currentUserInfo = @{
    "UserName" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "ComputerName" = $env:COMPUTERNAME
    "UserSID" = (Get-CimInstance -ClassName Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
    "UserProfile" = $env:USERPROFILE
    "DateTime" = Get-Date
}

# 显示当前用户信息
Write-Host "当前用户信息："
Write-Host "用户名: $($currentUserInfo.UserName)"
Write-Host "用户域: $($currentUserInfo.UserDomain)"
Write-Host "计算机名: $($currentUserInfo.ComputerName)"
Write-Host "用户SID: $($currentUserInfo.UserSID)"
Write-Host "用户配置文件路径: $($currentUserInfo.UserProfile)"
Write-Host "获取时间: $($currentUserInfo.DateTime)"

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# 将用户信息保存到随机命名的.ps1文件中
$content = @"
# 保存的用户信息 - 生成时间: $($currentUserInfo.DateTime)
`$userInfo = @{
    "UserName" = "$($currentUserInfo.UserName)"
    "UserDomain" = "$($currentUserInfo.UserDomain)"
    "ComputerName" = "$($currentUserInfo.ComputerName)"
    "UserSID" = "$($currentUserInfo.UserSID)"
    "UserProfile" = "$($currentUserInfo.UserProfile)"
    "DateTime" = "$($currentUserInfo.DateTime)"
}

# 显示保存的用户信息
Write-Host "保存的用户信息："
foreach (`$key in `$userInfo.Keys) {
    Write-Host "`$(`$key): `$(`$userInfo[`$key])"
}
"@

# 写入文件
Set-Content -Path $randomFileName -Value $content

Write-Host "用户信息已保存到文件: $randomFileName"