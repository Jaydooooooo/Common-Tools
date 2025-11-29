#!/usr/bin/env bash
set -e

echo "===> 检查是否存在本地安装脚本 nt_install.sh ..."

if [ -f "./nt_install.sh" ]; then
    echo "检测到本地安装脚本 nt_install.sh，直接使用本地脚本安装..."
    chmod +x ./nt_install.sh
    ./nt_install.sh
else
    echo "未发现本地安装脚本，使用官方一键脚本安装 nexttrace ..."
    curl -sL nxtrace.org/nt | bash
fi

# 再确认一下 nexttrace 是否安装成功
if ! command -v nexttrace >/dev/null 2>&1; then
    echo "错误：nexttrace 似乎没有安装成功，请检查上面的报错信息。"
    exit 1
fi

echo "nexttrace 已就绪，可以开始测试。"

while true; do
    # 1. 让用户输入 IP / 域名
    read -rp "请输入要测试的 IP 或域名: " target

    if [ -z "$target" ]; then
        echo "输入不能为空，请重新输入。"
        continue
    fi

    # 2. 执行测试
    echo "开始测试：nexttrace $target"
    nexttrace "$target"

    # 3. 是否继续
    read -rp "测试完成，是否继续测试？[Y/n]: " answer

    case "$answer" in
        [Nn]*)
            echo "已退出脚本。"
            break
            ;;
        *)
            # 默认视为 Y，继续从“请输入 ip”开始
            continue
            ;;
    esac
done
