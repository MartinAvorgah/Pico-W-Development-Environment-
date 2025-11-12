FROM ubuntu:22.04

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies needed for Pico SDK and USB tools
RUN apt-get update && apt-get install -y \
    git \
    cmake \
    gcc-arm-none-eabi \
    libnewlib-arm-none-eabi \
    build-essential \
    libstdc++-arm-none-eabi-newlib \
    python3 \
    python3-pip \
    libusb-1.0-0-dev \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Clone the Pico SDK FIRST (picotool needs it)
RUN git clone https://github.com/raspberrypi/pico-sdk.git /pico-sdk
WORKDIR /pico-sdk
RUN git submodule update --init

# Set environment variable for SDK location
ENV PICO_SDK_PATH=/pico-sdk

# Now install picotool (it needs PICO_SDK_PATH to be set)
RUN git clone https://github.com/raspberrypi/picotool.git /picotool
WORKDIR /picotool
RUN git submodule update --init
RUN mkdir build && cd build && cmake .. && make && make install

# Copy build script and make it executable
COPY build-flash-monitor.sh /usr/local/bin/bfm
RUN chmod +x /usr/local/bin/bfm

# Set working directory for projects
WORKDIR /project