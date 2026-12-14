FROM python:3.15.3-slim-bookworm@sha256:703fe652e2a2e47adbeaad9e7513221004a80f013c7c2e01a5ddccf2854c43cc AS build

WORKDIR /src
COPY . /src
RUN pip install --no-cache-dir --prefix=/install ".[service]"

FROM python:3.15.3-slim-bookworm@sha256:703fe652e2a2e47adbeaad9e7513221004a80f013c7c2e01a5ddccf2854c43cc

RUN apt-get update \
    && apt-get install -y --no-install-recommends firejail \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --create-home --uid 10001 agentshield

COPY --from=build /install /usr/local

USER agentshield
WORKDIR /home/agentshield

ENTRYPOINT ["agentshield"]
CMD ["--version"]
