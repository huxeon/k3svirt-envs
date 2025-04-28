# syntax=docker/dockerfile:1

FROM debian:bookworm-slim

RUN apt-get update && \
    apt-get install --no-install-recommends -y \
            build-essential \
            python3 \
            python3-venv \
            git \
            cmake

RUN python3 -m venv /venv && \
    . /venv/bin/activate && \
    pip install -i https://mirrors.tuna.tsinghua.edu.cn/pypi/web/simple conan && \
    conan profile detect
    
WORKDIR /repo
RUN . /venv/bin/activate && \
    git clone --depth 1 https://github.com/kubernetes-client/c.git && \
    cd c/kubernetes && \
    conan create . --build=missing
