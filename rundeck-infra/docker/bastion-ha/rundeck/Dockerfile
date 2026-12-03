#FROM rundeck/rundeck:SNAPSHOT
FROM rundeckpro/enterprise:3.3.10

USER root

RUN apt-get -y update && \
    apt-get -y install \
    software-properties-common  \
    apt-transport-https \
    iputils-ping \
    netcat-traditional \
    unzip \
    zip

#set rundeck password
RUN echo 'rundeck:rundeck' | chpasswd

USER rundeck
ENV RDECK_BASE=/home/rundeck

RUN mkdir data

COPY --chown=rundeck:root ./plugins ./libext
# OpenSSH Bastion node executor / file copier, from the official release
ADD --chown=rundeck:root https://github.com/rundeck-plugins/openssh-bastion-node-execution/releases/download/1.0.3/openssh-bastion-node-execution-1.0.3.zip ./libext/

VOLUME ["/home/rundeck/server/data"]

EXPOSE 4440
ENTRYPOINT [ "docker-lib/entry.sh" ]
