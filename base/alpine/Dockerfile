FROM alpine:3.24.4

ENV LANG=C.UTF-8 \
    LC_ALL=C.UTF-8

RUN apk add --no-cache \
        bash \
        bash-completion \
        ca-certificates \
        curl \
    # Set root's login shell to Bash
    && sed -i 's|^root:x:0:0:root:/root:/bin/sh$|root:x:0:0:root:/root:/bin/bash|' /etc/passwd

COPY .bashrc /root/.bashrc

SHELL ["/bin/bash", "-c"]

CMD ["/bin/bash"]
