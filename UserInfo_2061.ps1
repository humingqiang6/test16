# 保存的用户信息 - 生成时间: 10/16/2025 14:34:47
$userInfo = @{
    "UserName" = ""
    "UserDomain" = ""
    "ComputerName" = ""
    "HomeDirectory" = "/root"
    "OSPlatform" = "Debian GNU/Linux 12 (bookworm)"
    "UserSID" = "N/A (Unix/Linux system)"
    "DateTime" = "10/16/2025 14:34:47"
}

# 显示保存的用户信息
Write-Host "保存的用户信息："
foreach ($key in $userInfo.Keys) {
    Write-Host "$($key): $($userInfo[$key])"
}
