FILESEXTRAPATHS:prepend := "${THISDIR}/gstreamer1.0/1.28:"

SRC_URI:append = "\
    file://0002-gstreamer1.0-Add-meson-option-to-build-all-plugins.patch \
"
