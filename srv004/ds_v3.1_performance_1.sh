# 默认值
MAX_CONCURRENCY=""
REQUEST_RATE=40

# 解析命令行参数
while [[ $# -gt 0 ]]; do
    case $1 in
        --max-concurrency)
            MAX_CONCURRENCY="$2"
            shift 2
            ;;
        --request-rate)
            REQUEST_RATE="$2"
            shift 2
            ;;
        --help)
            echo "Usage: $0 [options]"
            echo "Options:"
            echo "  --max-concurrency <value>  Maximum concurrency (default: unlimited)"
            echo "  --request-rate <value>     Request rate (default: 40)"
            echo "  --help                     Show this help message"
            exit 0
            ;;
        *)
            echo "Unknown option: $1"
            echo "Use --help for usage information"
            exit 1
            ;;
    esac
done

echo "[INFO] Running performance benchmark with:"
echo "       Max Concurrency: ${MAX_CONCURRENCY:-unlimited}"
echo "       Request Rate: $REQUEST_RATE"

VLLM_USE_V1=1 \
VLLM_V1_USE_PREFILL_DECODE_ATTENTION=0 \
FLASH_ATTENTION_TRITON_AMD_ENABLE="TRUE" \
VLLM_USE_TRITON_FLASH_ATTN=1 \
VLLM_USE_RAY_COMPILED_DAG_CHANNEL_TYPE="nccl" \
VLLM_USE_RAY_COMPILED_DAG_OVERLAP_COMM=1 \
VLLM_USE_RAY_WRAPPED_PP_COMM=1 \
VLLM_LOGGING_LEVEL=DEBUG \
#VLLM_TORCH_PROFILER_DIR=/app/671b_profile/ \
python3 /app/vllm/benchmarks/benchmark_serving.py \
        --backend vllm \
        --model /share/models/deepseek-ai/DeepSeek-R1-0528/ \
        --port 6750 \
        --endpoint /v1/completions \
        --dataset-path /share/datasets/ShareGPT_V3_unfiltered_cleaned_split.json \
        ${MAX_CONCURRENCY:+--max-concurrency $MAX_CONCURRENCY} \
        --request-rate $REQUEST_RATE \
        --force-complete-prompts \
        --trust-remote-code \
        --seed 0 \
        --num-prompts 7000


