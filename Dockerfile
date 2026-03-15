FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    build-essential \
    iproute2 \
    iputils-ping \
    net-tools \
    tcpdump \
    isc-dhcp-client \
    netcat-openbsd \
    vim \
    git \
    pkg-config \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace
