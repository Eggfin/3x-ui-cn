# 3x-ui 命令行菜单汉化

[MHSanaei/3x-ui](https://github.com/MHSanaei/3x-ui) **v3.13.0** 的 SSH 管理菜单（`x-ui` 命令）中文版。只翻译显示文字，不改动命令和判断逻辑。

## 安装

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/Eggfin/3x-ui-cn/main/install.sh)
```

- 已安装 3x-ui：只替换 `/usr/bin/x-ui`，不动面板和数据，原英文菜单会先备份。
- 未安装 3x-ui：先运行官方脚本安装 v3.13.0，再汉化菜单。

## 恢复英文

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/Eggfin/3x-ui-cn/main/install.sh) restore
```

## 说明

- 更新面板或更新菜单会下载官方脚本，菜单会变回英文。面板版本仍为 v3.13.0 时，重新运行安装命令即可。
- 官方安装/更新脚本，以及面板程序、acme.sh、systemctl 等自身的输出仍是英文。

许可证：GPL-3.0，与上游相同。原作者：MHSanaei 及 3x-ui 贡献者。
