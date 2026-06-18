FROM ollama/ollama:latest

RUN apt-get update && \
    apt-get install -y curl

RUN curl -fsSL https://github.com/open-webui/open-webui/releases/latest/download/open-webui-linux.tar.gz \
    -o webui.tar.gz

RUN mkdir -p /app && \
    tar -xzf webui.tar.gz -C /app

COPY start.sh /start.sh

RUN chmod +x /start.sh

EXPOSE 8080

CMD ["/start.sh"]