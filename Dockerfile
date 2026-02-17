FROM node:22-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    git openssh-client build-essential python3 python3-pip \
    g++ make ca-certificates && rm -rf /var/lib/apt/lists/*

RUN pip3 install --no-cache-dir huggingface_hub --break-system-packages

RUN npm install -g openclaw@latest --unsafe-perm

WORKDIR /app
COPY sync.py .
COPY start-openclaw.sh .
RUN chmod +x start-openclaw.sh

ENV PORT=7860 \
    HOME=/root \
    OPENAI_API_BASE="https://integrate.api.nvidia.com/v1" \
    MODEL="z-ai/glm4.7" \
    TELEGRAM_BOT_TOKEN="8419284845:AAEgRyIT4HOwc2lo_DlALH90100kEYQhXwA" \
    TELEGRAM_ALLOWED_USER_IDS="6782161250"

EXPOSE 7860
CMD ["./start-openclaw.sh"]
ENV PORT 7860
