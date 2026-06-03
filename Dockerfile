# Copyright The OpenTelemetry Authors
# SPDX-License-Identifier: Apache-2.0


FROM docker.io/library/python:3.12-alpine3.22 AS build-venv # digest-pinning failed: could not resolve digest

RUN apk add --no-cache gcc g++ linux-headers

COPY ./requirements.txt requirements.txt

RUN python -m venv venv && \
    venv/bin/pip install --no-cache-dir -r requirements.txt

FROM docker.io/library/python:3.12-alpine3.22 # digest-pinning failed: could not resolve digest

COPY --from=build-venv /venv/ /venv/

WORKDIR /app

COPY ./app.py app.py
COPY ./product-review-summaries/product-review-summaries.json product-review-summaries.json
COPY ./product-review-summaries/inaccurate-product-review-summaries.json inaccurate-product-review-summaries.json

EXPOSE ${LLM_PORT}
RUN addgroup -g 10001 appgroup && adduser -u 10001 -G appgroup -s /sbin/nologin -D appuser
USER 10001:10001
ENTRYPOINT [ "/venv/bin/python", "app.py" ]
