# 3x-ui 命令行菜单汉化

[MHSanaei/3x-ui](https://github.com/MHSanaei/3x-ui) **v3.13.0** 的 SSH 管理菜单（`x-ui` 命令）中文版。只翻译显示文字，不改动命令和判断逻辑。

## 安装

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/Eggfin/3x-ui-cn/main/install.sh)
```

- 已安装 3x-ui：只替换 `/usr/bin/x-ui`，不动面板和数据，原英文菜单会先备份。
- 未安装 3x-ui：先运行官方脚本安装 v3.13.0，再汉化菜单。

## 使用方法

用 root 登录服务器，输入 `x-ui` 打开中文菜单，再输入编号并回车；输入 `0` 退出。

```bash
x-ui
```

常用菜单项：

| 编号 | 功能 |
|---|---|
| 2 | 更新面板 |
| 7 | 重置用户名和密码 |
| 8 | 重置面板访问路径 |
| 10 | 修改面板端口 |
| 11 | 查看当前设置和访问地址 |
| 12 / 13 / 14 | 启动 / 停止 / 重启面板 |
| 16 / 17 | 查看状态 / 日志管理 |
| 20 | SSL 证书管理 |
| 22 | IP 限制管理 |
| 23 | 防火墙管理 |
| 26 | 启用 BBR |

也可以不进菜单，直接运行命令：

| 命令 | 功能 |
|---|---|
| `x-ui start` | 启动面板 |
| `x-ui stop` | 停止面板 |
| `x-ui restart` | 重启面板和 Xray |
| `x-ui restart-xray` | 只重启 Xray |
| `x-ui status` | 查看状态 |
| `x-ui settings` | 查看当前设置 |
| `x-ui enable` / `x-ui disable` | 启用 / 禁用开机自启 |
| `x-ui log` | 查看日志 |
| `x-ui banlog` | 查看 Fail2ban 封禁日志 |
| `x-ui update` | 更新面板（更新后菜单会变回英文） |
| `x-ui uninstall` | 卸载面板（会删除面板数据） |
| `x-ui help` | 查看全部命令 |

忘记登录信息时：用菜单 `11` 查看端口和访问路径，用菜单 `7` 重置用户名和密码。

## 恢复英文

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/Eggfin/3x-ui-cn/main/install.sh) restore
```

## 说明

- 更新面板或更新菜单会下载官方脚本，菜单会变回英文。面板版本仍为 v3.13.0 时，重新运行安装命令即可。
- 官方安装/更新脚本，以及面板程序、acme.sh、systemctl 等自身的输出仍是英文。

许可证：GPL-3.0，与上游相同。原作者：MHSanaei 及 3x-ui 贡献者。
