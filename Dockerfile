# DocReader 独立镜像构建（aegis-docreader 仓库）
# 构建：docker build -t aegis-docreader .
# 运行：暴露 50051，需配置 DOCREADER_* 等环境变量

FROM registry.cn-hangzhou.aliyuncs.com/spotter/python:3.12

WORKDIR /app

#RUN apt-get update && apt-get install -y --no-install-recommends \
#    gcc python3-dev libjpeg-dev zlib1g-dev libpq-dev libffi-dev libgl1 libglib2.0-0 antiword ca-certificates \
#    && rm -rf /var/lib/apt/lists/*


RUN apt-get update && apt-get install -y --no-install-recommends \
    libjpeg-turbo8 libpq5 libgl1-mesa-glx libglib2.0-0 antiword ca-certificates \
    && rm -rf /var/lib/apt/lists/*


COPY . .

RUN pip config set global.index-url https://mirrors.aliyun.com/pypi/simple/ \
    && python -m pip install --upgrade pip \
    && pip install .

EXPOSE 50051

CMD ["python", "main.py"]
