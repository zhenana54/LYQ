@echo off
chcp 65001 >nul
echo ========================================
echo     🚀 上传到 GitHub
echo ========================================
echo.
cd /d "%~dp0"
echo 当前目录: %cd%
echo.
git status
echo.
echo ========================================
echo 正在推送到 GitHub...
echo ========================================
git push -u origin main
echo.
if %errorlevel% equ 0 (
    echo ✅ 上传成功！
) else (
    echo ❌ 上传失败
    echo.
    echo 提示：
    echo 1. 确保网络连接正常
    echo 2. 如果需要登录，输入 GitHub 账号和 Personal Access Token
    echo 3. 或者访问 https://github.com/settings/tokens/new 创建 token
)
echo.
pause