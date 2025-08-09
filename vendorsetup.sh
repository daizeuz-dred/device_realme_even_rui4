echo start cloning repos
VT=vendor/realme/even/even-vendor.mk
if ! [ -a $VT ]; then git clone -b main-oss https://github.com/Badmaneers/vendor_realme_even_rui4 vendor/realme/even
fi
KT=kernel/realme/mt6768/build.sh
if ! [ -a $KT ]; then rm -rf kernel/realme/even && git clone -b rui4-main-upstream  --recurse-submodules https://github.com/Badmaneers/kernel_realme_even.git kernel/realme/even
fi
MTK_SEPOLICY=device/mediatek/sepolicy_vndr/SEPolicy.mk
if ! [ -a $MTK_SEPOLICY ]; then git clone https://github.com/LineageOS/android_device_mediatek_sepolicy_vndr device/mediatek/sepolicy_vndr
fi
MTK=hardware/mediatek/Android.bp
if ! [ -a $MTK ]; then git clone https://github.com/LineageOS/android_hardware_mediatek hardware/mediatek
fi
OPLUS=hardware/oplus/Android.bp
if ! [ -a $OPLUS ]; then git clone https://github.com/LineageOS/android_hardware_oplus hardware/oplus
fi
VT-IMS=vendor/mediatek/ims/ims.mk
if ! [ -a $VT-IMS ]; then git clone https://github.com/techyminati/android_vendor_mediatek_ims.git vendor/mediatek/ims
fi
# POCKET=packages/apps/PocketMode/pocket_mode.mk
# if ! [ -a $POCKET ]; then git clone https://github.com/realme-mt6768-dev/packages_apps_PocketMode packages/apps/PocketMode
# fi
