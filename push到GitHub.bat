@echo off
title 一键提交
cd /d "%~dp0"
:: 提示输入
set /p msg=请输入本次提交的描述（支持中文）:
if "%msg%"=="" (
    echo 提交描述不能为空！
    pause
    exit /b 1
)
:: 提交 & 推送
git add .
git commit -m "%msg%"
git push
:: 把脚本自身设为隐藏
attrib +h "%~f0"
echo 提交完成，脚本已自动隐藏。
pause