# Hyperpower · HyperProve 复现

[论文](https://aclanthology.org/2026.emnlp-main.212/) · [上游源码](https://github.com/Savoxism/HyperProve/tree/c83fe32afb60bbfbaccaf4be982887e1e8dbc222) · [原始说明](README.upstream.md) · [上游 MIT 许可](LICENSE.HyperProve)

## 安装与离线检查

在仓库根目录使用 Python 3.11。依赖锁基于 macOS arm64、Python 3.11.14。首次下载需要 Git 和 curl，脚本逐项核对上游 Git 对象哈希，已校验的文件可复用。

```bash
python3.11 -m venv .venv
.venv/bin/python -m pip install -r requirements.lock
bash fetch_assets.sh
.venv/bin/python main.py --help
test -f .env || cp .env.example .env
```

## 启动实验

在本地 .env 中填写 LLM_API_KEY 和 LLM_BASE_URL。接口需要支持 openai/gpt-oss-20b 聊天和 BAAI/bge-m3 嵌入。若嵌入服务单独部署，填写 EMBEDDING_BASE_URL，两个服务共用密钥。不要提交密钥。

先用 MuSiQue 子集测试。限制题数仍会处理子集语料并产生 API 费用。

```bash
.venv/bin/python main.py --dataset-name subset_musique \
  --dataset-path datasets/subset_musique_questions.json \
  --corpus-path datasets/subset_musique_corpus.json \
  --limit-questions 1 --max-workers 2 --llm-max-workers 2 --skip-judge
```

全量运行会依次处理 MuSiQue、HotpotQA 和 2WikiMultiHopQA，每组默认最多 1000 题。根据接口限额设置并发，结果写入 outputs_hyperprove/。

```bash
MAX_WORKERS=4 LLM_MAX_WORKERS=4 bash reproduce_hyperprove.sh
```
