@ECHO ON

cd ace-basic
docker build -t ace-basic:13.0.10.0-windows .
cd ..\ace-mqclient
docker build -t ace-mqclient:13.0.10.0-windows .
cd ..\ace-sample
docker build -t ace-sample:13.0.10.0-windows .
