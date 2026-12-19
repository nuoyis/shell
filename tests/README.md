# Shell 脚本测试方案（dev 审核稿）

本目录放在 `dev` 分支供审核。流水线当前执行：

1. `bash -n`：所有 `*.sh` / `*.bash` 语法检查。
2. `shellcheck --format=tty --severity=warning`：对全部 shell 脚本做静态检查（warning 及以上失败，style/info 作为提示不影响流水线）。
3. `bats --tap tests`：发现 `tests/**/*.bats` 时运行行为测试。

## 后续行为测试范围

- `tests/scripts.bats`：检查脚本存在性和安全帮助分支，只做不会修改 runner 系统的断言。
- 对 `nuoyis-init.sh`、`k8s-install.sh`、`migrate2rocky9.sh` 这类会修改系统或联网的脚本，不在 CI 中执行其主体逻辑；只做语法和 shellcheck 的 dry-run 测试。
- 测试脚本只能在隔离的临时 HOME / 临时目录中运行，不能修改 runner 系统。

审核通过后，再把 `tests/scripts.bats` 和本说明合并到 `main`；`main` 只发布 `shell-check.yml` 流水线而不默认放入测试草案。
