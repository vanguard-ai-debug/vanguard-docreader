# Vanguard DocReader

Python gRPC 文档解析服务，支持 PDF、Word、图片等多种格式。

## 开发

```bash
pip install -e .
python -m docreader.server
```

## 构建

```bash
docker build -t vanguard-docreader .
```

## 部署

```bash
./scripts/deploy.sh
```
