# llama-swap

llama-swap is a tool for managing and swapping LLMs.

## Environment Setup

Create a `.env` file in the root directory with the following variables:

```sh
# .env
HF_TOKEN=<optional hugging face cli token with READ perms>
LLAMA_SWAP_API_KEY=...
```

### Environment Variables

- `HF_TOKEN`: Optional. Used by the model downloader to authenticate with Hugging Face.
- `LLAMA_SWAP_API_KEY`: Required. Used to secure the llama-swap API.

You can generate a random `LLAMA_SWAP_API_KEY` with the following command:
```sh
printf "sk-%s\n" "$(head -c 48 /dev/urandom | base64)"
```

## Models

Models are automatically downloaded by the `model-downloader` service into the `./models` directory.

## Getting Started

### Start the services
To start llama-swap and the model downloader in the background:
```sh
docker compose up -d
```

### Access the UI
Once the services are running, you can access the web interface at:
`http://localhost:9090`

### Shutdown the services
To stop and remove the containers:
```sh
docker compose down
```
