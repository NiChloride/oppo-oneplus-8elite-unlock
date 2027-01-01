@ECHO OFF
set root_img=root.img
TITLE 小米红米V AB机型一键刷入magisk模板        作者酷安：莫离孑然             QQ群:781557296②341601563③594911404
color 3f
cd /d "%~dp0"
:MENU
CLS
ECHO.
ECHO.

ECHO.	
ECHO.	使用前请务必阅读注意事项
ECHO.
ECHO.	请确保您是小米红米V AB机型出厂为安卓11或者12的机型
ECHO.			
ECHO.	请确保你的系统MIUI版本和修补后boot的MIUI版本相对应
ECHO.			
ECHO.	否则变砖后果自负,请看清楚再用
ECHO.
ECHO.	作者:莫离孑然 QQ群:781557296②341601563③594911404
ECHO.
ECHO.	需要自己手动进入fastboot模式 也就是大家俗称的兔子 注:新版系统取消了兔子的图标
ECHO.
ECHO.        将手机关机 关机后同时按住音量减和开机键即可进入fastboot模式
ECHO.
set /p choice=按数字"1" 并回车继续操作,按任意键退出! 请输入1:

if not "%choice%"=="" set choice=%choice:~0,1%
if /i "%choice%"=="1" goto FASTBOOT_MODE
ECHO.
ECHO.按键错误!  看不懂汉字是不
ECHO.已退出,谢谢使用!

pause >NUL
EXIT
:FASTBOOT_MODE
CLS
ECHO.
ECHO.        一键安装magisk
ECHO.***********************************************
ECHO.	请确保手机已经使用数据线连接电脑了
ECHO.
ECHO.	请确认:
ECHO.
ECHO. 	1.确保你手机在fastboot
ECHO.
ECHO.	2.确保你已经安装好驱动
ECHO.
ECHO.	按任意键继续
ECHO.            
ECHO.***********************************************
ECHO.
pause>nul
goto FLASHING

:FLASHING
CLS
ECHO.
ECHO.         一键安装magisk
ECHO.***********************************************
ECHO.
ECHO.	检查设备连接状态中.....
ECHO.
ECHO.	如果很长时间没反应请确认	
ECHO.      
ECHO.	数据线是否正常
ECHO.      
ECHO.        驱动是否已经安装完毕
ECHO.      
ECHO.	解压后运行 如果没解压就运行求求你别玩了
ECHO.
ECHO.	手机在fastboot模式中
ECHO.
ECHO.	已经全部确认后请重新打开工具
ECHO.***********************************************
timeout /t 2 /nobreak >NUL
fastboot.exe wait-for-device >NUL 2>NUL

CLS
ECHO.
ECHO.         一键安装magisk
ECHO.***********************************************
ECHO.
ECHO.
ECHO.         安装magisk中.........................
ECHO.
ECHO.
ECHO.***********************************************
ECHO.
ECHO.	是否成功 成功为OKAY   否则失败  你滴明白？
ECHO.
ECHO.	如果长时间没有反应请重启工具并重新进入fastboot
ECHO.
fastboot.exe flash boot_a "%root_img%" || goto FLASH_FAILED
fastboot.exe flash boot_b "%root_img%" || goto FLASH_FAILED
timeout /t 6 /nobreak >NUL
goto FLASH_OVER
:FLASH_FAILED
ECHO.
ECHO. 操作出错，未能进入！

timeout /t 6 /nobreak >NUL
CLS
ECHO.
ECHO.***********************************************
ECHO.
ECHO. 	操作出错，未能进入!
ECHO.
ECHO.           1.请检查手机型号是否正确
ECHO. 
ECHO.           2.请确认FastBoot是否正常
ECHO. 
ECHO.           3.艹了 解压后再运行行不
ECHO. 
ECHO.           4.如果不成功，请别玩了
ECHO.
ECHO.           按任意键退出
ECHO.***********************************************
ECHO.
timeout /t 1 /nobreak >NUL
pause >NUL
EXIT


:FLASH_OVER
CLS
ECHO.
ECHO.***********************************************
ECHO.           刷入完成 祝你玩机愉快！
ECHO.
ECHO.           作者酷安：莫离孑然
ECHO. 
ECHO.	     QQ群:781557296②341601563③594911404
ECHO.   
ECHO.           按任意键关闭此窗口 手机会自动重启
ECHO.***********************************************
ECHO.
fastboot.exe reboot
pause >NUL