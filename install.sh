#!/bin/bash
# 3x-ui SSH 菜单汉化安装脚本
#   安装：bash <(curl -fsSL https://raw.githubusercontent.com/Eggfin/3x-ui-cn/main/install.sh)
#   恢复英文：在上面的命令末尾加 restore
PANEL_VERSION="3.13.0"
MENU_SHA256="d2bef4d6bca1867c0fd00be7648ec0b5d1a1b8a095ff10ead3c1c72576f3a306"
MENU_URL="https://raw.githubusercontent.com/Eggfin/3x-ui-cn/main/x-ui.sh"
OFFICIAL_INSTALL="https://raw.githubusercontent.com/MHSanaei/3x-ui/v${PANEL_VERSION}/install.sh"
MENU="/usr/bin/x-ui"
BACKUP_DIR="/usr/local/share/3x-ui-cn"
BACKUP="${BACKUP_DIR}/x-ui.en.sh"
PANEL="${XUI_MAIN_FOLDER:-/usr/local/x-ui}/x-ui"
MARK="# 3x-ui-cn:"

red='\033[0;31m'; green='\033[0;32m'; yellow='\033[0;33m'; plain='\033[0m'
die() { echo -e "${red}$1${plain}" >&2; exit 1; }

[[ $EUID -eq 0 ]] || die "请使用 root 用户运行（先执行 sudo -i）"
command -v curl > /dev/null || die "缺少 curl，请先安装"
command -v sha256sum > /dev/null || die "缺少 sha256sum，请先安装 coreutils"

if [[ "$1" == "restore" ]]; then
    [[ -s "$BACKUP" ]] || die "没有找到英文菜单备份：${BACKUP}"
    install -m 755 "$BACKUP" "$MENU" || die "恢复失败"
    echo -e "${green}已恢复英文菜单。${plain}"
    exit 0
fi

if [[ ! -x "$PANEL" ]]; then
    echo -e "${yellow}未检测到 3x-ui，先运行官方安装脚本安装 v${PANEL_VERSION}（安装过程为英文）...${plain}"
    official=$(curl -fsSL "$OFFICIAL_INSTALL") || die "官方安装脚本下载失败"
    bash <(printf '%s\n' "$official") "v${PANEL_VERSION}"
    [[ -x "$PANEL" ]] || die "3x-ui 安装未完成，菜单未汉化"
fi

current=$("$PANEL" -v 2> /dev/null | tr -d '[:space:]')
if [[ "$current" != "$PANEL_VERSION" && "$FORCE" != "1" ]]; then
    echo -e "${yellow}面板版本是 ${current:-未知}，此汉化菜单对应 ${PANEL_VERSION}，部分功能可能不匹配。${plain}"
    read -rp "仍要继续吗？[y/N]：" answer
    [[ "$answer" == "y" || "$answer" == "Y" ]] || die "已取消，未作任何更改。"
fi

tmp=$(mktemp) || die "无法创建临时文件"
trap 'rm -f "$tmp"' EXIT
curl -fsSL "$MENU_URL" -o "$tmp" || die "汉化菜单下载失败，未作任何更改。"
echo "${MENU_SHA256}  ${tmp}" | sha256sum -c - > /dev/null 2>&1 || die "文件校验失败，未作任何更改。如仓库刚更新，请过几分钟再试。"
bash -n "$tmp" || die "脚本语法检查失败，未作任何更改。"

if [[ -s "$MENU" ]] && ! grep -qF "$MARK" "$MENU"; then
    mkdir -p "$BACKUP_DIR" && cp -f "$MENU" "$BACKUP" || die "备份英文菜单失败，未作任何更改。"
fi
install -m 755 "$tmp" "$MENU" || die "安装汉化菜单失败"
echo -e "${green}汉化完成，输入 x-ui 打开中文菜单。${plain}"
