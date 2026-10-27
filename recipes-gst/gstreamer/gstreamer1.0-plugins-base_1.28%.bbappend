require ${@bb.utils.contains('BASEMACHINE', 'kalama', bb.utils.contains('PRODUCT', 'ubuntu', bb.utils.contains('DISTRO_FEATURES', 'qimsdk-layers', 'gstreamer-common.inc', '', d), '', d), '', d)}
require ${@bb.utils.contains('BASEMACHINE', 'kalama', bb.utils.contains('PRODUCT', 'ubuntu', bb.utils.contains('DISTRO_FEATURES', 'qimsdk-layers', 'update-alternatives/gstreamer1.0-plugins-base.inc', '', d), '', d), '', d)}

PACKAGECONFIG:remove = "opengl gles2 egl glx wayland"

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}/1.28:"

SRC_URI:append = "\
    file://0001-video-Add-support-for-NV12_Q08C-compressed-8-bit-for.patch \
    file://0002-gstreamer1.0-plugins-base-Add-meson-option-to-build-.patch \
    file://0004-videometa-Update-the-aggregation-logic-for-stride-al.patch \
    file://0005-video-Add-support-for-NV12_Q10LE32C-compressed-10-bit-format.patch \
"
