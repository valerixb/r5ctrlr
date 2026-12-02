#
# This recipe copies to the image the web pages that allow
# command and control of the R5 controller (via the SCPI server)
#

SUMMARY = "R5 controller web interface"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "file://usr"

S = "${UNPACKDIR}"

#FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
RDEPENDS:${PN} += "python3-core"

do_install() {
    install -d ${D}/usr
    cp -r ${S}/usr ${D}
    #cp --no-dereference --preserve=mode,timestamps,links -R ${S}/usr ${D}
}

FILES:${PN} += "/usr"
