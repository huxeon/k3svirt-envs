# syntax=docker/dockerfile:1

FROM debian:bookworm-slim

RUN sed -i 's/deb.debian.org/mirrors.ustc.edu.cn/g' /etc/apt/sources.list.d/debian.sources && \
    apt-get update && \
    apt-get install --no-install-recommends -y \
            build-essential \
            cmake \
            pkg-config \
            libvirt-dev
