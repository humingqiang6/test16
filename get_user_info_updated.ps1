# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中（跨平台版本）

# 获取当前用户信息（跨平台方法）
$currentUserInfo = @{
    "UserName" = $env:USERNAME
    "UserDomain" = $env:USERDOMAIN
    "ComputerName" = $env:COMPUTERNAME
    "HomeDirectory" = $env:HOME
    "OSPlatform" = $PSVersionTable.OS
    "DateTime" = Get-Date
}

# 如果在Windows上运行，尝试获取更多用户信息
if ($IsWindows) {
    try {
        $userSID = (Get-CimInstance -ClassName Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
        $currentUserInfo["UserSID"] = $userSID
    } catch {
        $currentUserInfo["UserSID"] = "N/A (Windows API not available)"
    }
} else {
    # 在非Windows系统上设置默认值
    $currentUserInfo["UserSID"] = "N/A (Unix/Linux system)"
}

# 显示当前用户信息
Write-Host "当前用户信息："
foreach ($key in $currentUserInfo.Keys) {
    Write-Host "$($key): $($currentUserInfo[$key])"
}

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# 将用户信息保存到随机命名的.ps1文件中
$content = @"
# 保存的用户信息 - 生成时间: $($currentUserInfo.DateTime)
`$userInfo = @{
    "UserName" = "$($currentUserInfo.UserName)"
    "UserDomain" = "$($currentUserInfo.UserDomain)"
    "ComputerName" = "$($currentUserInfo.ComputerName)"
    "HomeDirectory" = "$($currentUserInfo.HomeDirectory)"
    "OSPlatform" = "$($currentUserInfo.OSPlatform)"
    "UserSID" = "$($currentUserInfo.UserSID)"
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