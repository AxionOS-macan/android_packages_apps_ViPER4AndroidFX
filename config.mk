# Product configuration can be parsed before the my-dir helper is defined.
# Capture this file's directory before inheriting any other makefiles.
VIPER_PATH := $(patsubst %/,%,$(dir $(lastword $(MAKEFILE_LIST))))

# SEPolicy
BOARD_VENDOR_SEPOLICY_DIRS += $(VIPER_PATH)/sepolicy/vendor

PRODUCT_PACKAGES += \
    ViPER4Android \
    libv4a_aidl
