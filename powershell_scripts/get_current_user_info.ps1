# PowerShell脚本：获取当前用户信息
# 此脚本应在Windows PowerShell环境中运行

# 获取当前用户上下文
$current_user_context = [System.Security.Principal.WindowsIdentity]::GetCurrent()

Write-Host "当前用户信息："
Write-Host "用户名: $($current_user_context.Name)"
Write-Host "用户类型: $($current_user_context.UserType)"
Write-Host "认证类型: $($current_user_context.AuthenticationType)"
Write-Host "是否为管理员: $($current_user_context.IsAdmin)"