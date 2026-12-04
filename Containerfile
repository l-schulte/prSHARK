FROM python:3.11-slim-bookworm

RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    && rm -rf /var/lib/apt/lists/*

ARG PYCOSHARK_SPEC=""
COPY . /prSHARK
RUN pip3 install --no-cache-dir /prSHARK \
    && if [ -n "$PYCOSHARK_SPEC" ]; then pip3 install --no-cache-dir --no-deps --force-reinstall "$PYCOSHARK_SPEC"; fi
