FROM debian:trixie-slim

RUN apt-get update && apt-get upgrade -y \
    && apt-get install -yq --no-install-recommends \
       curl ca-certificates unzip \
       less locales-all \
       git \
       sudo \
       extrepo libatomic1 \
    && groupadd --gid 1000 sanori \
    && useradd --uid 1000 --gid sanori --shell /bin/bash --create-home sanori \
    && echo "sanori ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/sanori \
    && chmod 0440 /etc/sudoers.d/sanori

#Install mise
RUN extrepo enable mise \
    && apt update \
    && apt install -y mise
#    && rm -rf /var/lib/apt/lists/*

USER sanori
WORKDIR /home/sanori

# Install python & node by mise
RUN mise use -g node@26 python@3 \
    && echo 'eval "$(mise activate bash)"' >> ~/.bashrc

# Install opencode
RUN curl -fsSL https://opencode.ai/v2/install | bash

WORKDIR /app

CMD ["/bin/bash"]
