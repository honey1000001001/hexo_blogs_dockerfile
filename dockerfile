# 基础镜像：选择轻量且稳定的 Node.js 18 阿尔卑斯版本（体积小、启动快）
FROM node:18-alpine

# 设置工作目录：容器内所有操作都在 /hexo 目录下进行，避免文件混乱
WORKDIR /hexo

# 安装 Hexo 命令行工具：全局安装 hexo-cli，确保能执行 hexo 相关命令
RUN npm install -g hexo-cli

# 暴露端口：开放容器内 4000 端口（与 Hexo 默认端口一致，供外部访问）
EXPOSE 4000

# 容器启动命令：启动 Hexo 服务，-i 0.0.0.0 允许外部设备（如手机）访问，而非仅本地
CMD ["hexo", "init"]

CMD ["hexo", "server", "-p", "4000", "-i", "0.0.0.0"]

