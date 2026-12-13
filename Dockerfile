FROM node:24-slim

RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN git clone https://github.com/Aditya1404Sal/wasmdroid .

EXPOSE 8497

CMD ["node", "local/run.mjs"]
