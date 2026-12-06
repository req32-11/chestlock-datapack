# 箱子锁数据包 · Minecraft 26.1.2

纸当钥匙、命令当锁。不依赖任何模组。

## 原理（26.1.2 已改字段名，这版写对了）

`net.minecraft.world.LockCode` 在 26.1.2 是：

```java
public final class LockCode extends Record {
    private final ItemPredicate predicate;
    public static final String TAG_LOCK = "lock";
    public boolean canUnlock(Player);
}
```

- 字段名是 **`lock`**（小写），老的 `Lock:"123"` 已经没人读了
- 值不是字符串，而是 **`ItemPredicate`**：`{items, count, components}`
- `DataComponentMatchers` 匹配 `custom_name`，所以钥匙必须是**名字正好等于密码的纸**

写入的写法：

```
lock:{items:["minecraft:paper"],components:{"minecraft:custom_name":"123"}}
```

## 命令

| 命令 | 作用 |
|---|---|
| `/function chestlock:lock {pwd:"123"}` | 给身边 3 格内最近的容器上锁 |
| `/function chestlock:key {pwd:"123"}` | 直接发一张名字为 `123` 的纸钥匙 |
| `/function chestlock:check` | 查看身边容器锁了什么（`data get` 输出） |
| `/function chestlock:unlock` | 强拆，不需要密码 |
| `/function chestlock:reset` | 删掉身边 3 格内所有容器的密码，箱子直接解锁 |

## 设计说明

- **不用视线采样，改成半径扫描**：以玩家为原点，79 个点（-2..2 x/z、-2..1 y，半径 ≤2.9）按距离升序，
  命中最近的一个容器就锁，`hit` 标记保证只锁一个
- **没有 `return`**：`/function` 不会打印 `returned 0` 这类中间值
- 钥匙别用铁砧改名，直接用 `key` 命令发，避免组件样式对不上

## 自动打包

push `main` 或手动 `workflow_dispatch` → 校验结构 + 静态检查 + 打包 `chestlock-26.1.2.zip`；
打 `v*` tag 时自动发 Release。

## 手势上锁（v10）

手里拿一块**用铁砧改过名的铁锭**，对容器右键即可上锁 —— 不需要任何指令。

- 触发条件（advancement `chestlock:lock_on_use`）：`minecraft:any_block_use` + 主手铁锭 + 目标方块在 `#chestlock:lockable`
- 密码来源：主手铁锭的 `minecraft:custom_name` 组件，原样抄进 `lock` 的 `ItemPredicate`
- 每次触发后自动 `advancement revoke @s only`，可无限次使用
- ⚠️ 潜行（Shift）+ 手上拿东西时，原版会直接跳过方块交互（`ServerPlayerGameMode.useItemOn` 里 `isSecondaryUseActive` 分支），任何触发器都收不到，所以潜行右键没有反应
