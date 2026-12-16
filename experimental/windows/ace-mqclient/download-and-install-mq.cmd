ECHO ON

cd c:\tmp

REM ****************************************************************
REM 
REM Network setup - may not always be needed!
REM 
REM **************************************************************** 
ipconfig /all
REM Not clear why we need this sometimes, but DNS resolution doesn't always work out-of-the-box
netsh interface ip set dns name="Ethernet" static 8.8.8.8

REM Use this one with --isolation process (sometimes has no effect)
REM netsh interface ip set dns name="vEthernet" static 8.8.8.8

REM **************************************************************** 
REM 
REM Download the aria2 utility to speed up the MQ download by using
REM multiple connections to the server.
REM 
REM **************************************************************** 
REM Windows curl doesn't support --dns-servers 8.8.8.8
curl --location -o aria2.zip https://github.com/aria2/aria2/releases/download/release-1.36.0/aria2-1.36.0-win-64bit-build1.zip
dir c:\tmp\aria2.zip
powershell -Command "Expand-Archive -Path c:\tmp\aria2.zip -DestinationPath c:\tmp\aria-unzip"


REM **************************************************************** 
REM 
REM Download the MQ image and unzip it.
REM 
REM **************************************************************** 
c:\tmp\aria-unzip\aria2-1.36.0-win-64bit-build1\aria2c.exe -s 10 -j 10 -x 10 %1
dir c:\tmp
powershell -Command "Expand-Archive -Path c:\tmp\10.0.0.6-IBM-MQC-Win64.zip -DestinationPath c:\tmp\mq-unzip"
dir c:\tmp\mq-unzip
del /q c:\tmp\10*.zip

REM **************************************************************** 
REM 
REM Install MQ itself with the correct options. Install logs will 
REM be placed in c:\tmp\mq-install.log if anything goes wrong.
REM 
REM **************************************************************** 
cd c:\tmp\mq-unzip\

msiexec /i "C:\tmp\mq-unzip\MQClient\Windows\MSI\IBM MQ.msi" /l*v c:\tmp\mq-install.log /qn TRANSFORMS="1033.mst" AGREETOLICENSE="yes" ADDLOCAL="Client,Toolkit"

dir "C:\Program Files\IBM\MQ"
dir "C:\ProgramData\IBM\MQ"

REM **************************************************************** 
REM 
REM Clean up to make the resulting image size smaller.
REM 
REM **************************************************************** 
cd c:\tmp
rmdir /s /q c:\tmp\mq-unzip
