# 箱子锁数据包 · Minecraft 26.1.2（NeoForge 26.1.2.129）

纸当钥匙，铁锭当锁，木棍（名 `0`）当撬棍。

## 装法

把 `chestlock-26.1.2.zip` 丢进 `存档/datapacks/`，进游戏 `/reload`。

## 上锁（手势）

1. 铁砧给铁锭改名，名字就是密码（如 `123`）；
2. 手持这块铁锭，右键容器（**别按 Shift**，潜行会跳过方块交互）；
3. 提示上锁成功，箱子从此要同名纸才能开。

## 撬锁（v11）

1. 铁砧把木棍改名成 `0`（铁砧产出 `{"text":"0"}` 组件，判定只认这个形态）；
2. 手持木棍右键任意上锁容器 → 锁被删，提示 `[已解锁] 锁被撬开了`；
3. 再点一下即可打开（第一次点击会先响原版"容器被锁住"）。

## 指令

| 指令 | 作用 |
| --- | --- |
| `/function chestlock:lock {pwd:"123"}` | 身边 3 格内最近容器上锁 |
| `/function chestlock:key {pwd:"123"}` | 发一张密码纸 |
| `/function chestlock:check` | 查看当前锁 |
| `/function chestlock:unlock` | 强拆（不校验密码） |
| `/function chestlock:reset` | 删掉身边所有容器的密码 |
| `/function chestlock:status` | 内部 storage 排查 |

## 判定规则

- 半径 2.9（站 2 格内有效），超距提示"距离过远，请靠近再试"；
- 非容器方块一律无效；
- 容器白名单在 `data/chestlock/tags/block/lockable.json`（27 种）。

## 实现要点

- 锁写入 `lock:{items:["minecraft:paper"],components:{"minecraft:custom_name":"<密码>"}}`（26.1.2 已废弃老 `Lock` 字符串）；
- 手势靠 advancement 触发器 `minecraft:any_block_use`，容器 `useWithoutItem` 恒返回 SUCCESS，所以锁着的箱子照样触发；
- `advancement` 的 `location` 必须是**数组**，写成单个对象会整份解析失败；
- 包内不得出现 `return`，否则 `/function` 会回显 `returned 0`。

## 本地构建

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1
```
产物 `chestlock-26.1.2.zip` 在仓库根。