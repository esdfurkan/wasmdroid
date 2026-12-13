FROM node:26-slim

RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN git clone https://github.com/Aditya1404Sal/wasmdroid . \
    && sed -i 's/127\.0\.0\.1/0.0.0.0/g' local/run.mjs local/serve-local.mjs

EXPOSE 8497

CMD ["node", "local/run.mjs"]
