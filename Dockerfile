# DocReader 独立镜像构建（vanguard-docreader 仓库）
# 构建：docker build -t vanguard-docreader .
# 运行：暴露 50051，需配置 DOCREADER_* 等环境变量

FROM registry.cn-hangzhou.aliyuncs.com/spotter/python:3.12

WORKDIR /app

# 使用阿里云 Debian 源，加速 apt 下载
RUN sed -i 's|http://deb.debian.org|http://mirrors.aliyun.com|g' /etc/apt/sources.list.d/debian.sources 2>/dev/null || true \
    && sed -i 's|http://security.debian.org|http://mirrors.aliyun.com/debian-security|g' /etc/apt/sources.list.d/debian.sources 2>/dev/null || true \
    && sed -i 's|http://deb.debian.org|http://mirrors.aliyun.com|g' /etc/apt/sources.list 2>/dev/null || true \
    && sed -i 's|http://security.debian.org|http://mirrors.aliyun.com/debian-security|g' /etc/apt/sources.list 2>/dev/null || true

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc python3-dev libjpeg-dev zlib1g-dev libpq-dev libffi-dev \
    libjpeg62-turbo libpq5 libgl1 libglib2.0-0 antiword ca-certificates \
    && rm -rf /var/lib/apt/lists/*

COPY . .

RUN pip config set global.index-url https://mirrors.aliyun.com/pypi/simple/ \
    && python -m pip install --upgrade pip \
    && pip install .

EXPOSE 50051

CMD ["python", "main.py"]
