# Dust 9B on OpenScale Serverless

Linux/amd64 image for serving [Sandflow Dust 9B](https://huggingface.co/Sandflow/dust-research-v1-9b)
with vLLM and the [OpenScale adapter](https://openscale.so/docs/serverless).
It returns Sand3D Python source, not meshes. Treat generated code as untrusted and run it only in an isolated sandbox.

## Deployment

Use `ghcr.io/thesamecat2/openscale-dust-9b:latest` or replace `latest` with a published full Git commit SHA.
For private packages, configure read-only registry credentials in OpenScale.
Use one CUDA 13 compatible GPU (Sandflow recommends at least 40 GB VRAM; RTX PRO 6000 96 GB suggested).
Set a spending cap before starting. Startup time is billable. Pause pods after use.

The image contains **no weights or credentials**. The first start requires outbound access to Hugging Face
and space for about 18 GB of weights in addition to the runtime. The Dockerfile pins the model revision,
vLLM and adapter. OpenScale supplies the served model ID and authentication. The adapter listens on port 8000.

Use OpenScale chat completions with the endpoint model ID. For a text test, send the system message
`You are a Sandflow 3D model.` and this user message, preserving the blank line:

```text
{"task":"generate","lang":"sand3d","version":"1.x.x","form":"parts","joints":false}

A rectangular steel cargo crate with reinforced corners and two recessed handles.
```

Use temperature 0 and up to 15,000 output tokens within the 16,384-token context.
The model accepts up to four images; see the model card for image preparation and prompt formatting.

## Build

The main branch workflow builds the image and checks that the commit and latest tags resolve to the same manifest.
This does not test GPU inference. To check engine and adapter imports locally with Docker:

```sh
docker run --rm ghcr.io/thesamecat2/openscale-dust-9b:latest check
```

Dust weights are licensed [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/).
This wrapper does not grant additional rights to the model or its dependencies.
