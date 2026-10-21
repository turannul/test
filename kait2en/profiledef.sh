#!/usr/bin/env bash
# shellcheck disable=SC2034

iso_name="KaiT2en-Arch"
iso_label="KAIT2EN_ARCH"
iso_publisher="Turann_ <turanull000@gmail.com>"
iso_application="KaiT2en-Arch Install"
iso_version="$(date --date="@${SOURCE_DATE_EPOCH:-$(date +%s)}" +%d.%m.%Y)"
install_dir="arch"
bootmodes=('uefi.systemd-boot')
pacman_conf="pacman.conf"
airootfs_image_type="erofs"
airootfs_image_tool_options=('-zlzma,109' -E 'ztailpacking')
bootstrap_tarball_compression=(xz -9e)
kernel_params_x86_64="intel_iommu=on iommu=pt initcall_blacklist=cmos_init,magicmouse_driver_init pcie_aspm=force pcie_aspm.policy=powersave mem_sleep_default=deep"
file_permissions=(
  ["/etc/shadow"]="0:0:400"
  ["/root"]="0:0:750"
  ["/root/.gnupg"]="0:0:700"
  ["/usr/local/bin/choose-mirror"]="0:0:755"
  ["/usr/local/bin/Installation_guide"]="0:0:755"
  ["/usr/local/bin/livecd-sound"]="0:0:755"
)
