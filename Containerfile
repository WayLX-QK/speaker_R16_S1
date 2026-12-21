FROM docker.io/library/debian:trixie-slim

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    FORCE_UNSAFE_CONFIGURE=1 \
    BR2_CCACHE=y

RUN sed -i -e 's|deb.debian.org|mirrors.ustc.edu.cn|g' \
           -e 's|security.debian.org|mirrors.ustc.edu.cn|g' \
           /etc/apt/sources.list.d/debian.sources 2>/dev/null || \
    sed -i -e 's|deb.debian.org|mirrors.ustc.edu.cn|g' \
           -e 's|security.debian.org|mirrors.ustc.edu.cn|g' \
           /etc/apt/sources.list \
    && apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates curl wget git \
    build-essential bc bison flex cpio file gawk rsync patch perl \
    libncurses-dev libssl-dev libelf-dev zlib1g-dev \
    python3 python3-dev python3-setuptools python3-pyelftools swig \
    pkg-config unzip xz-utils zstd ccache \
    device-tree-compiler u-boot-tools sunxi-tools picocom \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work
CMD ["/bin/bash"]
