# syntax=docker/dockerfile:1

FROM debian:bookworm-slim

RUN apt-get update && \
    apt-get install --no-install-recommends -y \
      libvirt-dev \
      libvirt-clients \
      libvirt-daemon-system \
      qemu-system-x86
