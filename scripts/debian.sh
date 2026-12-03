#!/bin/bash 

clear 

counter=0

echo "DEBIAN 3.1 GNU/LINUX12 DEBIAN tty1" 

echo "The programs included with the Debian GNU/Linux system are free software;"
echo "the exact distribution terms for each program are described in the"
echo "individual files in /usr/share/doc/*/copyright."

while true  ; do
	read -p "DEBIAN login :" user 
	read -s -p "Password :" pass 
	if [ "$user" = "root" ] && [ "$pass" = "root" ]; then
		echo 
		echo "wellcome to DEBIAN GNU LINUX 1.0.0 "
		read -p "root@debian#:" quit

		if [ "$quit" = "exit" ];then 
		break
		fi	
	else 
		echo "login incorrect"
		counter=$((counter+1)) 
	fi
	if [ $counter -eq 3 ]; then 
		echo "you are timed out wait 10 seconds"
		sleep 10
		counter=0
	fi
	
done

