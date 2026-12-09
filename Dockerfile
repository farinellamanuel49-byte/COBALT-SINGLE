FROM ghcr.io/imputnet/cobalt:webserver
COPY cookies.json /app/cookies.json
EXPOSE 9000
