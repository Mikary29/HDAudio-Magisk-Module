#!/system/bin/sh
MODDIR=${0%/*}

# Set permissions and vendor_file context on the native C++ effect library
for lib in "$MODDIR/system/vendor/lib64/soundfx/libhdaudioeffect.so" ; do
    if [ -f "$lib" ]; then
        chmod 0644 "$lib"
        chcon u:object_r:vendor_file:s0 "$lib"
    fi
done

# Set permissions and vendor_configs_file context on patched audio effect configs
for cfg in "$MODDIR/system/vendor/etc/audio_effects_config.xml" ; do
    if [ -f "$cfg" ]; then
        chmod 0644 "$cfg"
        chcon u:object_r:vendor_configs_file:s0 "$cfg"
    fi
done

# Set permissions and system_file context if HDAudio.apk is bundled in the module
for apk in "$MODDIR/system/priv-app/HDAudio/HDAudio.apk" ; do
    if [ -f "$apk" ]; then
        chmod 0644 "$apk"
        chcon u:object_r:system_file:s0 "$apk"
    fi
done

# Set permissions and system_file context if HDAudio.apk is bundled in the module
for cfg in "$MODDIR/system/etc/sysconfig/com.michael.hdaudio.xml" ; do
    if [ -f "$cfg" ]; then
        chmod 0644 "$cfg"
        chcon u:object_r:system_file:s0 "$cfg"
    fi
done
