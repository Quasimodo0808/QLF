#!/bin/bash

CONTAINER_NAME="vllm_deepseek_v3.1_boot"
IMAGE_ID="78cdcaaffd8e"

# 检查容器是否存在
if docker ps -a --format "table {{.Names}}" | grep -q "^${CONTAINER_NAME}$"; then
    echo "${CONTAINER_NAME} already exists"
    
    # 检查容器是否正在运行
    if docker ps --format "table {{.Names}}" | grep -q "^${CONTAINER_NAME}$"; then
        echo "${CONTAINER_NAME} is running"
        # 非交互模式下不需要attach容器
        if [ -t 0 ]; then
            docker attach ${CONTAINER_NAME}
        fi
    else
        echo "start the existing ${CONTAINER_NAME}"
        docker start ${CONTAINER_NAME}
        # 非交互模式下不需要attach容器
        if [ -t 0 ]; then
            docker attach ${CONTAINER_NAME}
        fi
    fi
else
    echo "${CONTAINER_NAME} does not exist，creating a new container"
    # 非交互模式下使用-d参数后台运行
    if [ -t 0 ]; then
	echo "it"
        docker run -it \
            --privileged \
            --network=host \
            --device=/dev/kfd \
            --device=/dev/dri \
            --group-add video \
            --cap-add=SYS_PTRACE \
            --security-opt seccomp=unconfined \
            --name ${CONTAINER_NAME} \
            -v /home/longfei:/workspace \
            -v /share:/share \
            -v /boot/:/boot/ \
	        -v /nfs_share:/nfs_share \
            --shm-size 100g \
            ${IMAGE_ID} \
            /bin/bash
    else
        docker run -d \
            --privileged \
            --network=host \
            --device=/dev/kfd \
            --device=/dev/dri \
            --group-add video \
            --cap-add=SYS_PTRACE \
            --security-opt seccomp=unconfined \
            --name ${CONTAINER_NAME} \
            -v /home/longfei:/workspace \
            -v /share:/share \
            -v /boot/:/boot/ \
	        -v /nfs_share:/nfs_share \
            --shm-size 100g \
            ${IMAGE_ID} \
            tail -f /dev/null
    fi
fi
