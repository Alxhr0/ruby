FROM docker.io/library/debian:unstable AS base

COPY gems/scripts/assets/package.sh /tmp/scripts/assets/package.sh

COPY gems/scripts/base/00-files.sh /tmp/scripts/base/00-files.sh
RUN --mount=type=bind,from=ctx,source=/gems,target=/ctx/gems \
    bash /tmp/scripts/base/00-files.sh

COPY gems/scripts/base/00-repos.sh /tmp/scripts/base/00-repos.sh
RUN bash /tmp/scripts/base/00-repos.sh

COPY gems/scripts/bootstrap/00-bootc.sh /tmp/scripts/bootstrap/00-bootc.sh
RUN bash /tmp/scripts/bootstrap/00-bootc.sh


COPY gems/scripts/base/boot/00-kernel.sh /tmp/scripts/base/boot/00-kernel.sh
RUN bash /tmp/scripts/base/boot/00-kernel.sh

COPY gems/scripts/base/drivers/nvidia.sh /tmp/scripts/base/drivers/nvidia.sh
RUN bash /tmp/scripts/base/drivers/nvidia.sh

COPY gems/scripts/base/drivers/external.sh /tmp/scripts/base/drivers/external.sh
RUN bash /tmp/scripts/base/drivers/external.sh

COPY gems/scripts/base/10-packages.sh /tmp/scripts/base/10-packages.sh
RUN bash /tmp/scripts/base/10-packages.sh

COPY gems/system_files/ /
COPY gems/scripts/base/20-services.sh /tmp/scripts/base/20-services.sh
RUN bash /tmp/scripts/base/20-services.sh

COPY gems/scripts/desktop/00-core.sh /tmp/scripts/desktop/00-core.sh
RUN bash /tmp/scripts/desktop/00-core.sh

COPY gems/scripts/desktop/10-packages.sh /tmp/scripts/desktop/10-packages.sh
RUN bash /tmp/scripts/desktop/10-packages.sh

COPY gems/scripts/desktop/20-fonts.sh /tmp/scripts/desktop/20-fonts.sh
RUN bash /tmp/scripts/desktop/20-fonts.sh

COPY gems/scripts/base/boot/10-initramfs.sh /tmp/scripts/base/boot/10-initramfs.sh
RUN bash /tmp/scripts/base/boot/10-initramfs.sh

COPY gems/scripts/final/clean.sh /tmp/scripts/final/clean.sh
RUN bash /tmp/scripts/final/clean.sh

COPY gems/scripts/final/00-rootfs.sh /tmp/scripts/final/00-rootfs.sh
RUN bash /tmp/scripts/final/00-rootfs.sh

COPY gems/scripts/final/userconv /tmp/scripts/final/userconv
RUN python3 /tmp/scripts/final/userconv
