#!/system/bin/sh
MODDIR=${0%/*}

# Wait until Android finishes booting so init and network interfaces are ready
until [ "$(getprop sys.boot_completed)" = "1" ]; do
    sleep 2
done

# Enable ADB over TCP on port 5555 and restart adbd
resetprop service.adb.tcp.port 5555
stop adbd
start adbd
