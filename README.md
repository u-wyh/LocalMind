# LocalMind

用 Docker Compose 启动 Open WebUI，并连接 Linux 主机上的 Ollama。可以在浏览器里选择 Ollama 已安装的模型并完成一次本地对话。

## 本地演示

需要支持 `up --wait --wait-timeout` 的 Docker Compose 和由 systemd 管理的 Ollama。安装参考见 [环境说明](docs/environment.md)。用 `ollama list` 查看已有模型。容器通过 Compose 中配置的主机地址访问 Ollama，因此该地址需要能从 Docker 网络连通。启动时运行：

```sh
bash scripts/start.sh
bash scripts/status.sh
```

启动脚本最多等待 120 秒，直到 Open WebUI 容器通过镜像自带的健康检查。启动失败时，可在仓库目录运行 `docker compose logs open-webui` 查看原因。启动成功后，打开 [Open WebUI](http://localhost:3000)，选择一个已安装的模型并发送一条消息。结束后运行 `bash scripts/stop.sh` 停止 Web UI，Compose 命名卷会保存 Web UI 数据。

| 位置 | 内容 |
| --- | --- |
| [docker-compose.yml](docker-compose.yml) | Web UI 容器、端口、数据卷和 Ollama 连接地址 |
| [scripts/](scripts/) | 启动、检查状态、停止 |
| [configs/Modelfile](configs/Modelfile) | Ollama 模型配置示例 |
