FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

## General package configuration
RUN apt-get -y update && \
    apt-get -y install \
        sudo \
        unzip \
        zip \
        curl \
        xmlstarlet \
        netcat-traditional \
        software-properties-common \
        debconf-utils \
        ncurses-bin \
        iputils-ping \
        net-tools \
        apt-transport-https \
        git

## Install Java and the Rundeck CLI (rd) from its GitHub release
ARG RD_CLI_VERSION=2.2.1
RUN apt-get install -y openjdk-11-jre-headless && \
    curl -fsSL -o /tmp/rundeck-cli.deb \
      "https://github.com/rundeck/rundeck-cli/releases/download/v${RD_CLI_VERSION}/rundeck-cli_${RD_CLI_VERSION}-1_all.deb" && \
    apt-get install -y /tmp/rundeck-cli.deb && rm /tmp/rundeck-cli.deb


RUN mkdir -p scripts data
COPY scripts scripts

RUN chmod -R a+x scripts/*

CMD scripts/run.sh