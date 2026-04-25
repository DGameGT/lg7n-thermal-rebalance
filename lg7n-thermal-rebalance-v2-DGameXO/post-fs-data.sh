#!/system/bin/sh
echo -n "thermal_policy_00.conf" > /data/vendor/thermal/.current_tp
echo -n "thermal_policy_00.conf" > /data/vendor/thermal/.permanent_tp
chmod 640 /data/vendor/thermal/.current_tp
chmod 640 /data/vendor/thermal/.permanent_tp
chown root:system /data/vendor/thermal/.current_tp
chown root:system /data/vendor/thermal/.permanent_tp
