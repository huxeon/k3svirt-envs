# syntax=docker/dockerfile:1

FROM debian:bookworm-slim

RUN sed -i 's/deb.debian.org/mirrors.ustc.edu.cn/g' /etc/apt/sources.list.d/debian.sources && \
    apt-get update && \
    apt-get install --no-install-recommends -y \
            build-essential \
            ca-certificates \
            git \
            cmake \
            pkg-config \
            libvirt-dev \
            libssl-dev \
            libcurl4-openssl-dev \
            libwebsockets-dev \
            uncrustify

WORKDIR /repo
RUN git clone https://gitee.com/marshallchan/libyaml.git --depth 1 && \
    cd libyaml && \
    cmake -DCMAKE_INSTALL_PREFIX=/usr/local -DBUILD_TESTING=OFF -DBUILD_SHARED_LIBS=ON -S . -B build && \
    cmake --build build && \
    cd build && \
    make install
