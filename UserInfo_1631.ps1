# 保存的用户信息 - 生成时间: 
$userInfo = @{
    "UserName" = ""
    "UserDomain" = ""
    "ComputerName" = ""
    "UserSID" = ""
    "UserProfile" = ""
    "DateTime" = ""
}

# 显示保存的用户信息
Write-Host "保存的用户信息："
foreach ($key in $userInfo.Keys) {
    Write-Host "$($key): $($userInfo[$key])"
}
