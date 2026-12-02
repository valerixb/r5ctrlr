#
# This recipe adds the r5 elf to boot.bin
#

# Add dependency to your custom app
DEPENDS += "r5ctrlr-r5app"

# Add R5 binary to the boot image configuration
# do not use "BIF_PARTITION_ATTR:zynqmp:append" , otherwise it prevents the weak assignment (via ?=)
# by xilinx layers in /meta-xilinx/meta-xilinx-core/recipes-bsp/bootbin/machine-xilinx-zynqmp.inc:25
# which assigns it to:
#     [_defaultval] "${BIF_FSBL_ATTR} ${BIF_BITSTREAM_ATTR} ${BIF_TFA_ATTR} ${BIF_DEVICETREE_ATTR} ${BIF_SSBL_ATTR} ${BIF_UDFBH_ATTR} ${BIF_APPS_ATTR}"
# so, the right way is to properly set BIF_APPS_ATTR
BIF_APPS_ATTR = "r5ctrlr-r5app"
BIF_PARTITION_ATTR[r5ctrlr-r5app] = "destination_cpu=r5-0"
BIF_PARTITION_IMAGE[r5ctrlr-r5app] = "${DEPLOY_DIR_IMAGE}/R5app.elf"
