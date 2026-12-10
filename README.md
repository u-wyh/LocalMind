# LocalMind

在 Linux 上通过 Docker Compose 启动 Open WebUI，并连接同一台机器上的 Ollama。需要 Docker Compose 和通过 systemd 管理的 Ollama 服务。

```bash
bash scripts/start.sh
```

浏览器打开 [Open WebUI](http://localhost:3000)。检查服务状态用 `bash scripts/status.sh`，停止 Web UI 用 `bash scripts/stop.sh`。
