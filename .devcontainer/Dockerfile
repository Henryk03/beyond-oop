FROM texlive/texlive:latest

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        inkscape \
        fontconfig \
    && rm -rf /var/lib/apt/lists/*