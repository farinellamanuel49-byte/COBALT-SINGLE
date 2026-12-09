# Prende il generatore di token già compilato
FROM idmja/youtube-trusted-session-generator:latest AS potgen

# Parte dall'immagine ufficiale di Cobalt già compilata (con ffmpeg incluso)
FROM ghcr.io/imputnet/cobalt:10

# Copia il generatore di token dentro lo stesso container di Cobalt
COPY --from=potgen /app /potgen

# Avvia prima il generatore in locale sulla porta 8080 e poi Cobalt sulla porta 9000
RUN printf '#!/bin/sh\n\
PORT=8080 node /potgen/dist/webserver.js &\n\
sleep 4\n\
export YOUTUBE_SESSION_SERVER="http://127.0.0"\n\
exec node /app/src/cobalt.js\n' > /start.sh && chmod +x /start.sh

EXPOSE 9000
ENTRYPOINT ["/start.sh"]
