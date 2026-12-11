FROM docker.io/library/alpine:3.23

ARG VERSION
ARG TARGETARCH

# The bouncer changes the host firewall, so it runs as root with NET_ADMIN and NET_RAW.
# Alpine's iptables uses the nf_tables backend, which matches Docker on modern hosts.
RUN apk add --no-cache catatonit ipset iptables \
    && wget -qO- "https://github.com/crowdsecurity/cs-firewall-bouncer/releases/download/v${VERSION}/crowdsec-firewall-bouncer-linux-${TARGETARCH}.tgz" \
        | tar -xz -C /tmp \
    && install -m 0755 "/tmp/crowdsec-firewall-bouncer-v${VERSION}/crowdsec-firewall-bouncer" /usr/local/bin/crowdsec-firewall-bouncer \
    && rm -rf /tmp/crowdsec-firewall-bouncer-v*

ENTRYPOINT ["/usr/bin/catatonit", "--", "/usr/local/bin/crowdsec-firewall-bouncer"]
CMD ["-c", "/config/crowdsec-firewall-bouncer.yaml"]
