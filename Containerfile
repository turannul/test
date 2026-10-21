FROM archlinux:latest

RUN pacman-key --init
RUN pacman-key --populate
RUN pacman -Syu --noconfirm --needed archiso
RUN sed -i -E 's|^(\s*)chroot_add_mount udev "(\$1/dev)" -t devtmpfs -o mode=0755,nosuid|\1chroot_add_mount /dev "\2" --bind|' /usr/bin/pacstrap && grep -q -- 'chroot_add_mount /dev ' /usr/bin/pacstrap

WORKDIR /build

CMD ["bash"]
