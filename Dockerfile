FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    libx11-6 libxext6 libxrandr2 libxrender1 libxfixes3 \
    libgl1 libglu1-mesa \
    libsdl2-2.0-0 libsdl2-ttf-2.0-0 \
    zlib1g libpng16-16 libzip4 \
    libsm6 libice6 \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /root/.config/ppsspp

RUN printf '#!/bin/bash\ncd /opt/ppsspp && exec ./PPSSPPSDL "$@"\n' > /usr/local/bin/ppsspp-wrapper && chmod +x /usr/local/bin/ppsspp-wrapper

CMD ["tail", "-f", "/dev/null"]
