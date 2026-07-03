#!/bin/bash
# ============================================================
#  Headbox 操作手册 — 手机/局域网查看启动脚本
#  双击此文件即可启动服务器
#  确保电脑和手机连接同一个 WiFi
# ============================================================

# 切换到脚本所在目录
cd "$(dirname "$0")"

# 获取本机 IP 地址
IP=$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null || echo "localhost")

echo ""
echo "  ╔════════════════════════════════════════╗"
echo "  ║   🚀 Headbox 操作手册服务器已启动     ║"
echo "  ╠════════════════════════════════════════╣"
echo "  ║                                      ║"
echo "  ║   💻 电脑打开：                      ║"
echo "  ║   http://localhost:8080/headbox-manual.html"
echo "  ║                                      ║"
echo "  ║   📱 手机打开（同 WiFi）：            ║"
echo "  ║   http://$IP:8080/headbox-manual.html"
echo "  ║                                      ║"
echo "  ║   ⚠️ 按 Ctrl+C 可停止服务器          ║"
echo "  ╚════════════════════════════════════════╝"
echo ""

# 启动 Python HTTP 服务器
python3 -m http.server 8080
