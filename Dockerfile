# Digest-pinned so a build is reproducible. Dependabot's `docker` ecosystem
# (.github/dependabot.yml) keeps the tag and the digest current. Verified
# against the multi-arch index at push time:
#   docker buildx imagetools inspect python:3.13-slim
FROM python:3.15-slim@sha256:0f67aa500f18586fe4e9bb124c4431661e28e5254fddab76027fc8b8fc751b8a

COPY . /src
RUN pip install --no-cache-dir /src && rm -rf /src

# Run as a non-root user (semgrep dockerfile.security.missing-user*): the
# image never needs root at runtime, so drop privileges before ENTRYPOINT.
RUN useradd --create-home --uid 10001 --shell /usr/sbin/nologin tods
USER tods

ENTRYPOINT ["tods-validate"]
CMD ["--help"]
