FROM node:lts-trixie-slim

RUN apt-get update && apt-get upgrade -y \
    && apt-get install -yq --no-install-recommends \
       curl ca-certificates unzip \
       less locales-all \
       git \
       python3 python-is-python3 \
       sudo \
    && echo "node ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/node \
    && chmod 0440 /etc/sudoers.d/node
#    && rm -rf /var/lib/apt/lists/*

USER node
# Install opencode
RUN curl -fsSL https://opencode.ai/install | bash
# Install Deno
RUN curl -fsSL https://deno.land/x/install/install.sh | sh

WORKDIR /app

CMD ["/bin/bash"]
