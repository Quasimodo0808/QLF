export VLLM_USE_MODELSCOPE=1                         # 使用ModelScope下载模型文件
export VLLM_USE_TRITON_FLASH_ATTN=1                  # 启用Triton的FlashAttention实现
export FLASH_ATTENTION_TRITON_AMD_ENABLE="TRUE"      # 在AMD的显卡上利用Triton编译器生成FA kernel,与VLLM_USE_TRITON_FLASH_ATTN配合使用
export VLLM_USE_V1=1                                 # 使用vLLM v1推理引擎
export VLLM_V1_USE_PREFILL_DECODE_ATTENTION=0
export NCCL_IB_DISABLE=0                             # 使用InfiniBand进行GPU间通信，从而得到比以太网更好的通信性能
export NCCL_IBEXT_DISABLE=0                          # 与NCCL_IB_DISABLE配合使用，启用InfiniBand扩展功能
export NCCL_DMABUF_ENABLE=1                          # 启用DMA-BUF
export NCCL_IB_HCA=mlx5_0                            # HCA（Host Channel Adapter），类似于以太网的网卡
export GLOO_SOCKET_IFNAME=enp196s0f0np0                # 为GLOO指定了相应的网络接口
export NCCL_SOCKET_IFNAME=enp196s0f0np0                # 为NCCL指定了相应的网络接口
unset NCCL_DEBUG
export NCCL_NET_GDR_LEVEL=0                          # 禁用GDR提供更可靠的网络通信，虽然启用了InfiniBand（NCCL_IB_DISABLE=0），但是选择不使用最激进的优化以维持系统稳定性
export VLLM_HOST_IP=10.67.82.228                     # 指定主机IP地址，其它节点能够访问此地址。NCCL_SOCKET_IFNAME指定的是通信接口
export RAY_EXPERIMENTAL_NOSET_ROCR_VISIBLE_DEVICES=1 # 针对AMD ROCm平台的设置，该环境变量表示Ray不会自定设置ROCR_VISIBLE_DEVICES

export VLLM_USE_RAY_COMPILED_DAG_CHANNEL_TYPE="nccl"
export VLLM_USE_RAY_COMPILED_DAG_OVERLAP_COMM=1
export VLLM_USE_RAY_WRAPPED_PP_COMM=1
export RAY_CGRAPH_get_timeout=600
export RAY_CGRAPH_submit_timeout=1200
unset ROCR_VISIBLE_DEVICES
