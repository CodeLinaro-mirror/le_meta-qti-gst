FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}/1.28:"

SRC_URI:append = "\
  file://0001-gstreamer1.0-plugins-bad-Add-meson-option-to-build-a.patch \
  file://0002-waylandsink-release-pending-buffers-in-composer.patch \
  file://0003-waylandsink-support-gap-buffers.patch \
"

PACKAGECONFIG:append = " webrtc sctp srt srtp"
DEPENDS:append = " libnice libsrtp srt gbm"
PACKAGECONFIG:remove = "gl wayland"

do_configure:prepend:qrbx210-rbx() {
  install -d ${STAGING_DIR_HOST}${datadir}/wayland-protocols/stable/gbm-buffer-backend/
  cp ${WORKSPACE}/display/vendor/qcom/opensource/display/weston/protocol/gbm-buffer-backend.xml ${STAGING_DIR_HOST}${datadir}/wayland-protocols/stable/gbm-buffer-backend ||
  cp ${STAGING_DIR}/${MACHINE}/usr/share/libweston-10/protocols/gbm-buffer-backend.xml ${STAGING_DIR_HOST}${datadir}/wayland-protocols/stable/gbm-buffer-backend
}
