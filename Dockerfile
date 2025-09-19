FROM debian:stable-slim

RUN apt-get update
RUN apt-get install --no-install-recommends --yes ca-certificates curl git gnupg wget

# Install Volta:
RUN curl https://get.volta.sh | bash
ENV VOLTA_HOME /root/.volta
ENV PATH $VOLTA_HOME/bin:$PATH
RUN volta -v

# Install Node:
RUN volta install node
RUN node -v

# Install Corepack:
RUN volta install corepack
RUN corepack -v
RUN corepack enable

# Set the Chrome repo:
RUN wget --quiet --output-document - https://dl-ssl.google.com/linux/linux_signing_key.pub | apt-key add -
RUN echo "deb http://dl.google.com/linux/chrome/deb/ stable main" >> /etc/apt/sources.list.d/google.list

# Install Chrome:
RUN apt-get update
RUN apt-get install --no-install-recommends --yes google-chrome-stable