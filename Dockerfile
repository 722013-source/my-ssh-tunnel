FROM alpine:latest

# Установка SSH-сервера
RUN apk add --no-cache openssh-server && \
    mkdir -p /var/run/sshd && \
    echo "root:FlyIoPass456" | chpasswd && \
    sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config && \
    sed -i 's/#GatewayPorts no/GatewayPorts yes/' /etc/ssh/sshd_config

# Генерация хостовых ключей (обязательно для SSH)
RUN ssh-keygen -A

EXPOSE 22

# Запуск SSH-сервера
CMD ["/usr/sbin/sshd", "-D", "-e"]
