#!/bin/sh

if ! docker network inspect nettest-network >/dev/null 2>&1; then
  docker network create --driver bridge \
    --opt com.docker.network.driver.mtu=1350 nettest-network >/dev/null || exit 1
fi

docker run --rm -it \
  -u "$(id -u):$(id -g)" \
  --network nettest-network \
  --gpus all \
  --ipc host \
  --ulimit memlock=-1 \
  --ulimit stack=67108864 \
  --cap-add sys_nice \
  -v "/mnt/d/Chess/Data/data:/workspace/data:ro" \
  -v "/mnt/d/Chess/Data/scratch:/workspace/scratch" \
  -v "/mnt/d/Chess/Data/cidir:/workspace/cidir" \
  -v "$PWD:/workspace/nettest" \
  -v "/home/skdty/repos/nnue-pytorch:/workspace/nnue-pytorch" \
  -v "/home/skdty/repos/Stockfish:/workspace/Stockfish" \
  -e HOME=/workspace/scratch \
  -e PYTHONPATH=/workspace/nettest \
  -w /workspace \
  nettest:latest /bin/bash
