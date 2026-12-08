#!/usr/bin/env bash
#
# OrangeFox Recovery build environment setup for OnePlus 7T (hotdogb)
# Maintainer: Nasir
#

export OF_MAINTAINER="Nasir"
export FOX_BUILD_DEVICE="hotdogb"
export FOX_MAINTAINER_PATCH_VERSION="1"
export FOX_BUILD_TYPE="Unofficial"
export OF_TARGET_DEVICES="hotdogb,OnePlus7T,hotdog,OnePlus7TPro,hotdogg,OnePlus7TProNR"
export TARGET_DEVICE_ALT="hotdogb,OnePlus7T,hotdog,OnePlus7TPro,hotdogg,OnePlus7TProNR"

export FOX_AB_DEVICE=1
export OF_AB_DEVICE_WITH_RECOVERY_PARTITION=1

export OF_SCREEN_H=2400
export OF_STATUS_H=100
export OF_STATUS_INDENT_LEFT=48
export OF_STATUS_INDENT_RIGHT=48
export OF_CLOCK_POS=1
export OF_HIDE_NOTCH=1
export OF_ALLOW_DISABLE_NAVBAR=0

export OF_USE_MAGISKBOOT=1
export OF_USE_MAGISKBOOT_FOR_ALL_PATCHES=1
export OF_DONT_PATCH_ENCRYPTED_DEVICE=1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
export OF_SKIP_MULTIUSER_FOLDERS_BACKUP=1

export FOX_ENABLE_APP_MANAGER=1
export FOX_DELETE_AROMAFM=1
export FOX_USE_BASH_SHELL=1
export FOX_ASH_IS_BASH=1
export FOX_USE_TAR_BINARY=1
export FOX_USE_SED_BINARY=1
export FOX_USE_XZ_UTILS=1
export FOX_USE_NANO_EDITOR=1

export ALLOW_MISSING_DEPENDENCIES=true
export LC_ALL="C"

add_lunch_combo twrp_hotdogb-eng 2>/dev/null || true
