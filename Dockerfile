FROM vllm/vllm-openai:v0.33.0@sha256:d825baf9ce4b1b6bfc5ecc7b79880c7e6748c65a72d697ce3d47607aafa84c6e
COPY --link --from=us-docker.pkg.dev/openscale-prod-e73caa/serverless-templates/contract:v1@sha256:65ffc64873801472b202781f6d0e276fc17aa8f541a311ee30d1a1ec7683b20c /opt/serving /opt/serving
ENV LM_ENGINE=vllm
ENV LM_MODEL=Sandflow/dust-research-v1-9b
ENV LM_ARGS="--revision a27c8b9172695616e3bfe398a56b00e039ae946d --dtype bfloat16 --max-model-len 16384 --limit-mm-per-prompt.image 4 --max-num-seqs 4"
ENTRYPOINT ["bash", "/opt/serving/boot.sh"]
LABEL org.opencontainers.image.source="https://github.com/TheSameCat2/openscale-dust-9b" \
      org.opencontainers.image.description="OpenScale Serverless adapter for Dust 9B via vLLM. Model downloaded at startup."
