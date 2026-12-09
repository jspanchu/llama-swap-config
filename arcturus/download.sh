#!/bin/sh
# Models for arcturus. Run inside the model-downloader container, where /models is
# the shared ./models directory.
set -e
hf download unsloth/Qwen3.5-9B-GGUF --include Qwen3.5-9B-Q8_0.gguf --local-dir /models
