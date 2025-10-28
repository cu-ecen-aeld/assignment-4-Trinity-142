################################################################################
#
# aesd-assignments
#
################################################################################

AESD_ASSIGNMENTS_VERSION = '95913f77ddc3f095b2990cfa6bd4dc70b1cab85c'
AESD_ASSIGNMENTS_SITE = 'git@github.com:cu-ecen-aeld/assignments-3-and-later-Trinity-142.git'
AESD_ASSIGNMENTS_SITE_METHOD = git
AESD_ASSIGNMENTS_GIT_SUBMODULES = YES

define AESD_ASSIGNMENTS_BUILD_CMDS
	$(MAKE) -C $(@D)/finder-app all
	$(MAKE) -C $(@D)/aesd-char-driver all
endef

define AESD_ASSIGNMENTS_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/finder-app/writer $(TARGET_DIR)/usr/bin
	$(INSTALL) -D -m 0755 $(@D)/finder-app/finder.sh $(TARGET_DIR)/usr/bin
	$(INSTALL) -D -m 0755 $(@D)/finder-app/finder-test.sh $(TARGET_DIR)/usr/bin
	$(INSTALL) -D -m 0755 $(@D)/assignment-autotest/test/assignment4/tester.sh $(TARGET_DIR)/usr/bin
	$(INSTALL) -d -m 0755 $(TARGET_DIR)/etc/finder-app/conf
	$(INSTALL) -D -m 0755 $(@D)/finder-app/conf/assignment.txt $(TARGET_DIR)/etc/finder-app/conf
	$(INSTALL) -D -m 0755 $(@D)/finder-app/conf/assignment.txt $(TARGET_DIR)/etc/finder-app/conf
endef

$(eval $(generic-package))
