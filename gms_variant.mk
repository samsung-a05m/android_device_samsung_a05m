#
# Copyright (C) 2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#
MTG_EXIST := $(shell test -d vendor/gapps/arm64; echo $$?)

ifeq ($(MTG_EXIST),0)
$(call inherit-product, vendor/gapps/arm64/arm64-vendor.mk)
else
BUILD_WITH_GAPPS ?= false
ifeq ($(BUILD_WITH_GAPPS),true)
$(warning "Shipping with GMS Mini")
WITH_GMS := true
TARGET_USES_MINI_GAPPS := true
else
WITH_GMS := false
endif
endif
