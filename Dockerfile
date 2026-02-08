# DocReader 独立镜像构建（aegis-docreader 仓库）
# 构建：docker build -t aegis-docreader .
# 运行：暴露 50051，需配置 DOCREADER_* 等环境变量

FROM python:3.10-bookworm AS builder

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc python3-dev libjpeg-dev zlib1g-dev libpq-dev libffi-dev libgl1 libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

COPY pyproject.toml uv.lock ./
RUN pip install uv --break-system-packages && uv sync --locked --no-dev

COPY . .

# 若需重新生成 proto（可选）：RUN uv run python -m grpc_tools.protoc -I. --python_out=. --grpc_python_out=. proto/docreader.proto

FROM python:3.10-slim-bookworm

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    libjpeg62-turbo libpq5 libgl1 libglib2.0-0 antiword ca-certificates \
    && rm -rf /var/lib/apt/lists/*

ENV VIRTUAL_ENV=/app/.venv
COPY --from=builder /app/.venv /app/.venv
ENV PATH="${VIRTUAL_ENV}/bin:${PATH}"

COPY --from=builder /app /app

EXPOSE 50051

# 项目根即 docreader 包根，直接运行 main.py
CMD ["python", "main.py"]
