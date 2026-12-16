FROM alpine:3.25

RUN apk add --no-cache curl iproute2-minimal

COPY login.sh /usr/local/bin/bistu-login
RUN chmod 0755 /usr/local/bin/bistu-login

ENTRYPOINT ["/usr/local/bin/bistu-login"]
