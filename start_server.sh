#!/bin/bash

# Apifox MCP服务器启动脚本

echo "========================================"
echo "      Apifox MCP Server 启动脚本"
echo "========================================"

# 检查Python环境
if ! command -v python3 &> /dev/null; then
    echo "错误: 未找到Python 3。请先安装Python 3。"
    exit 1
fi

# 检查是否存在虚拟环境
if [ ! -d "venv" ]; then
    echo "创建虚拟环境..."
    python3 -m venv venv
fi

# 激活虚拟环境
echo "激活虚拟环境..."
source venv/bin/activate

# 安装依赖
echo "安装依赖包..."
pip install -r requirements.txt

# 启动服务器
echo "启动MCP服务器..."
echo "服务器已启动，等待连接..."
echo "按 Ctrl+C 停止服务器"
echo "========================================"

python3 main.py 