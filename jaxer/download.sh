#!/bin/sh
# Models for jaxer. Run inside the model-downloader container, where /models is
# the shared ./models directory.
set -e
hf download unsloth/gemma-4-31B-it-GGUF --include gemma-4-31B-it-UD-Q4_K_XL.gguf --include mmproj-BF16.gguf --local-dir /models
hf download unsloth/Qwen3.8-27B-GGUF --include Qwen3.8-27B-Q8_0.gguf --include mmproj-F16.gguf --local-dir /models/qwen3.8-27b
