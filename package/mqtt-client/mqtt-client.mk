################################################################################
#
# mqtt-client
#
################################################################################

MQTT_CLIENT_VERSION = adedbc27238a9dec556a85b2f745c912a611dce8
MQTT_CLIENT_SITE = $(TOPDIR)/../dist/nexus
MQTT_CLIENT_SITE_METHOD = local
MQTT_CLIENT_LICENSE = MIT
MQTT_CLIENT_DEPENDENCIES = openssl

define MQTT_CLIENT_BUILD_CMDS
	cd $(@D) && \
	$(TARGET_MAKE_ENV) \
		$(TARGET_CONFIGURE_OPTS) \
		$(PKG_CARGO_ENV) \
		$(MQTT_CLIENT_CARGO_ENV) \
		cargo build \
			--release \
			--manifest-path Cargo.toml \
			--locked \
			-p mqtt-client
endef

define MQTT_CLIENT_INSTALL_TARGET_CMDS
	$(INSTALL) -D $(@D)/target/$(RUSTC_TARGET_NAME)/release/mqtt-client \
		$(TARGET_DIR)/usr/bin/mqtt-client
endef

$(eval $(cargo-package))
