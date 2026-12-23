FROM docker.io/library/debian:unstable AS base

# Bootstrap Nushell
COPY gems/scripts/bootstrap/00-nushell.sh /tmp/scripts/bootstrap/00-nushell.sh
RUN  bash /tmp/scripts/bootstrap/00-nushell.sh

COPY gems/scripts/assets/live.nu /tmp/scripts/assets/live.nu
COPY gems/scripts/assets/package.nu /tmp/scripts/assets/package.nu

COPY gems/scripts/base/00-files.nu /tmp/scripts/base/00-files.nu
RUN --mount=type=bind,from=ctx,source=/gems,target=/ctx/gems \
    nu /tmp/scripts/base/00-files.nu

COPY gems/scripts/base/00-repos.nu /tmp/scripts/base/00-repos.nu
RUN nu /tmp/scripts/base/00-repos.nu

COPY gems/scripts/bootstrap/00-bootc.nu /tmp/scripts/bootstrap/00-bootc.nu
RUN nu /tmp/scripts/bootstrap/00-bootc.nu


COPY gems/scripts/base/boot/00-kernel.nu /tmp/scripts/base/boot/00-kernel.nu
RUN nu /tmp/scripts/base/boot/00-kernel.nu

COPY gems/scripts/base/drivers/nvidia.nu /tmp/scripts/base/drivers/nvidia.nu
RUN nu /tmp/scripts/base/drivers/nvidia.nu

COPY gems/scripts/base/drivers/external.nu /tmp/scripts/base/drivers/external.nu
RUN nu /tmp/scripts/base/drivers/external.nu

COPY gems/scripts/base/10-packages.nu /tmp/scripts/base/10-packages.nu
RUN nu /tmp/scripts/base/10-packages.nu

COPY gems/system_files/ /
COPY gems/scripts/base/20-services.nu /tmp/scripts/base/20-services.nu
RUN nu /tmp/scripts/base/20-services.nu

COPY gems/scripts/desktop/00-core.nu /tmp/scripts/desktop/00-core.nu
RUN nu /tmp/scripts/desktop/00-core.nu

COPY gems/scripts/desktop/10-packages.nu /tmp/scripts/desktop/10-packages.nu
RUN nu /tmp/scripts/desktop/10-packages.nu

COPY gems/scripts/desktop/20-fonts.nu /tmp/scripts/desktop/20-fonts.nu
RUN nu /tmp/scripts/desktop/20-fonts.nu

COPY gems/scripts/base/boot/10-initramfs.nu /tmp/scripts/base/boot/10-initramfs.nu
RUN nu /tmp/scripts/base/boot/10-initramfs.nu

COPY gems/scripts/final/00-rootfs.nu /tmp/scripts/final/00-rootfs.nu
RUN nu /tmp/scripts/final/00-rootfs.nu

COPY gems/scripts/final/clean.nu /tmp/scripts/final/clean.nu
RUN nu /tmp/scripts/final/clean.nu

COPY gems/scripts/final/userconv /tmp/scripts/final/userconv
RUN python3 /tmp/scripts/final/userconv
