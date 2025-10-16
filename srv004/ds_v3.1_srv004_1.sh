export VLLM_USE_RAY_COMPILED_DAG=1    # 启用预编译Ray任务/Actor调度DAG，减少调度开销，提高并发
export VLLM_USE_RAY_WRAPPED_PP_COMM=1 # 对pipeline通信进行封装，降低跨Actor通信频率
export VLLM_USE_TRITON_FLASH_ATTN=1
export FLASH_ATTENTION_TRITON_AMD_ENABLE="TRUE"
export VLLM_USE_V1=1
export VLLM_V1_USE_PREFILL_DECODE_ATTENTION=0
export NCCL_NET_GDR_LEVEL=0
export NCCL_DMABUF_ENABLE=1
export VLLM_MLA_DISABLE=0
export RAY_EXPERIMENTAL_NOSET_ROCR_VISIBLE_DEVICES=1
export VLLM_LOGGING_LEVEL=WARNING

export VLLM_USE_RAY_COMPILED_DAG_CHANNEL_TYPE="nccl"
export VLLM_USE_RAY_COMPILED_DAG_OVERLAP_COMM=1
export VLLM_USE_RAY_WRAPPED_PP_COMM=1
export RAY_CGRAPH_get_timeout=600
export RAY_CGRAPH_submit_timeout=1200
unset ROCR_VISIBLE_DEVICES
#export NCCL_DEBUG=INFO
#export VLLM_LOGGING_LEVEL=DEBUG
#export VLLM_TORCH_PROFILER_DIR=/app/671b_profile/ib/
#export HIP_VISIBLE_DEVICES=0,1,2,3,4,5,6,7

# 默认值
MAX_NUM_SEQS=256
MAX_NUM_BATCHED_TOKENS=2048
# 解析命令行参数
while [[ $# -gt 0 ]]; do
    case $1 in
        --max-num-seqs)
            MAX_NUM_SEQS="$2"
            shift 2
            ;; 
        --max-num-batched-tokens)
            MAX_NUM_BATCHED_TOKENS="$2"
            shift 2
            ;; 
        --help)
            echo "Usage: $0 [options]"
            echo "Options:"
            echo "  --max-num-seqs <value>    Maximum number of sequences (default: 512)"
            echo "  --max-num-batched-tokens <value>    Maximum number of batched tokens (default: 2048)"
            echo "  --help                    Show this help message"
            exit 0
            ;;
        *)
            echo "Unknown option: $1"
            echo "Use --help for usage information"
            exit 1
            ;;
    esac
done

echo "[INFO] Starting model server with:"
echo "      max-num-seqs: $MAX_NUM_SEQS"
echo "      max-num-batched-tokens: $MAX_NUM_BATCHED_TOKENS"

python   -m vllm.entrypoints.openai.api_server \
         --model=/share/models/deepseek-ai/DeepSeek-R1-0528/ \
         --dtype=auto \
         --max-model-len 8192 \
         --max-num-seqs $MAX_NUM_SEQS \
         --max-num-batched-tokens $MAX_NUM_BATCHED_TOKENS \
         --enable-expert-parallel \
         --tensor-parallel-size 8 \
         --pipeline-parallel-size 4 \
         --gpu-memory-utilization 0.8 \
         --trust-remote-code \
         --port 6750 \
         --seed 0 \
         --distributed-executor-backend ray
