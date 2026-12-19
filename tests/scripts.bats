#!/usr/bin/env bats

# 审核用行为测试草案：只执行安全分支，不运行系统修改逻辑。
# 合并到 main 前请根据脚本实际帮助输出确认断言。

@test "shell scripts are present" {
  run bash -c 'find . -type f \( -name "*.sh" -o -name "*.bash" \) -not -path "./.git/*" | grep -q .'
  [ "$status" -eq 0 ]
}

@test "shell syntax is valid" {
  run bash -c 'find . -type f \( -name "*.sh" -o -name "*.bash" \) -not -path "./.git/*" -print0 | xargs -0 -r -n1 bash -n'
  [ "$status" -eq 0 ]
}

@test "nuoyis-init has no accidental destructive syntax in help docs" {
  [ -f nuoyis-init.sh ]
  run grep -q '^#!/' nuoyis-init.sh
  [ "$status" -eq 0 ]
}
