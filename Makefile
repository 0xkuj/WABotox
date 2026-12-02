TARGET := iphone:clang:16.5:15.0
ARCHS = arm64 arm64e
THEOS_PACKAGE_SCHEME ?= rootless
INSTALL_TARGET_PROCESSES = WhatsApp WhatsAppSMB

# Reported OS. Override on the command line, e.g.
#   make package WAB_VERSION=27.3 WAB_BUILD=<build> WAB_DARWIN=27.3.0
WAB_VERSION ?= 27.2.1
WAB_BUILD ?= 24B156
WAB_DARWIN ?= 27.2.0

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = WABotox
WABotox_FILES = Tweak.x
WABotox_FRAMEWORKS = Foundation UIKit CoreFoundation
WABotox_CFLAGS = -fobjc-arc -Os \
	-DWAB_VERSION='"$(WAB_VERSION)"' -DWAB_BUILD='"$(WAB_BUILD)"' -DWAB_DARWIN='"$(WAB_DARWIN)"'

include $(THEOS_MAKE_PATH)/tweak.mk
