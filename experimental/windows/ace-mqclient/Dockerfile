
# ARG FROMIMAGE=mcr.microsoft.com/windows/servercore:ltsc2025
ARG FROMIMAGE=ace-basic:13.0.10.0-windows
FROM ${FROMIMAGE}

# docker build -t ace-mqclient:13.0.10.0-windows .

# Update as needed - downloads available via Fix Central
#ARG MQ_DOWNLOAD_URL=https://delivery04-bld.dhe.ibm.com/sdfdl/v2/sar/CM/WS/0em11/0/Xa.2/Xb.jusyLTSp44S0MSX0DnqKo8wFMEhTEkaYryjmFO6ROHCDmK3UkzhQi6Vzkjg/Xc.CM/WS/0em11/0/10.0.0.6-IBM-MQC-Win64.zip/Xd./Xf.LPR.D1VK/Xg.14182534/Xi.habanero/XY.habanero/XZ.qoxuwetHP0P2JCUg9H7InsTUUD1ufyi5/10.0.0.6-IBM-MQC-Win64.zip
ARG MQ_DOWNLOAD_URL=http://10.0.0.201:49177/mq/10.0.0.6-IBM-MQC-Win64.zip

WORKDIR c:\\tmp

# The commands to download and install the MQ product are more easily
# run from a CMD file than from within the Dockerfile itself.
COPY download-and-install-mq.cmd c:\\tmp\\download-and-install-mq.cmd

# MQ has issues with ContainerAdministrator due to the length of the name
# and the solution is to turn ContainerUser into an administrator
RUN NET LOCALGROUP "Administrators" "User Manager\ContainerUser" /add
USER ContainerUser

RUN c:\\tmp\\download-and-install-mq.cmd %MQ_DOWNLOAD_URL%

RUN NET LOCALGROUP "mqm" "User Manager\ContainerUser" /add
