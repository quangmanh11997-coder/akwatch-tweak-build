TARGET := iphone:clang:latest:15.0
INSTALL_TARGET_PROCESSES = Preferences SpringBoard
ARCHS = arm64 arm64e

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = AKWatch
AKWatch_FILES = Tweak.x
AKWatch_CFLAGS = -fobjc-arc -Wno-deprecated-declarations
AKWatch_FRAMEWORKS = UIKit Foundation Accounts

include $(THEOS)/makefiles/tweak.mk
