export RAY_SUPPRESS_STORAGE_WARNING=1  # 抑制存储警告
ray start --head --port=9125 --dashboard-port=8267 --node-ip-address=10.67.90.169  --object-store-memory 100000000000
