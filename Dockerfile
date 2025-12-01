# 1. 基础镜像 (GitHub 服务器拉取这个很快)
FROM pytorch/pytorch:2.6.0-cuda12.4-cudnn9-devel

# 2. 安装编译依赖
RUN apt-get update && apt-get install -y \
    git \
    build-essential \
    infiniband-diags \
    perftest \
    iproute2 \
    && rm -rf /var/lib/apt/lists/*

# 3. 下载并编译 NCCL Tests
WORKDIR /workspace
RUN git clone https://github.com/NVIDIA/nccl-tests.git && \
    cd nccl-tests && \
    make MPI=0 MPI_HOME=0 CUDA_HOME=/usr/local/cuda -j

# 4. 设置默认工作目录
WORKDIR /workspace/nccl-tests