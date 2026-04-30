FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV GETH_VERSION=1.8.16-477eb093
ENV GETH_DIR=/home/geth/geth-linux-amd64-1.8.16-477eb093

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    wget \
    tar \
    nano \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /home/geth

RUN wget https://gethstore.blob.core.windows.net/builds/geth-linux-amd64-${GETH_VERSION}.tar.gz \
 && tar -xvzf geth-linux-amd64-${GETH_VERSION}.tar.gz \
 && rm geth-linux-amd64-${GETH_VERSION}.tar.gz \
 && mkdir -p ${GETH_DIR}/private_net

WORKDIR ${GETH_DIR}

COPY genesis.json ./genesis.json

CMD ["/bin/bash"]
