# Minecraft Purpur 1.21.1 Generator Plugin for MCreator 2026.2

Generates real **Purpur 1.21.1** server plugins (`org.purpurmc.purpur:purpur-api:1.21.1-R0.1-SNAPSHOT`) and runs a real Purpur 1.21.1 server JAR downloaded from the PurpurMC v2 API.

## Installation

1. Zip the plugin files (`plugin.json`, `paper-1.21.1-purpur/`, `procedures/`, `triggers/`, `lang/`, `META-INF/`) so `plugin.json` is at the root of the `.zip`.
2. Place the `.zip` into `%userprofile%\.mcreator\plugins\`.
3. Launch MCreator 2026.2, open **New Workspace**, select the **Paper** tab, and choose **Minecraft Purpur for 1.21.1-2329** (coexists alongside the standard Paper 1.21.1 plugin without conflict).

## Purpur-Exclusive & Core Features

- **Purpur Procedure Category** (`Purpur -> Data` and `Purpur -> Actions`, 28 custom procedure blocks):
  - Player AFK check/toggle, Purpur client detection, fake death screen, player & world-wide colored block highlights & clearing
  - Ridable entity checks (`isRidable`, `isRidableInWater`, `hasRider`, `getRider`), daylight check, per-entity fire immunity & reset, daylight burning control
  - Purpur mob & item APIs: lobotomized villager check, rabid wolf check/toggle, Iron Golem / Snow Golem / Wither summoner lookup, item damage check
  - Server lag detection (`Bukkit.isLagging()`), Purpur server name, and dynamic furnace fuel registration/removal
- **All 19 Purpur-Exclusive Global Triggers**:
  - `PlayerAFKEvent`, `PreEntityExplodeEvent`, `PreBlockExplodeEvent`, `RidableSpacebarEvent`, `RidableMoveEvent`, `GoatRamEntityEvent`, `AnvilTakeResultEvent`, `AnvilUpdateResultEvent`, `GrindstoneTakeResultEvent`, `PlayerSetSpawnerTypeWithEggEvent`, `PlayerSetTrialSpawnerTypeWithEggEvent`, `BeeFoundFlowerEvent`, `BeeStartedPollinatingEvent`, `BeeStopPollinatingEvent`, `LlamaJoinCaravanEvent`, `LlamaLeaveCaravanEvent`, `PlayerBookTooLargeEvent`, `ExecuteCommandEvent`, `EntityTeleportHinderedEvent`
- **Extended Core Procedure Support**:
  - Includes delayed `wait` tasks, particle spawning, block placement/removal/replacement, entity teleportation & velocity, armor slot equipping, and main-thread-safe chat event dispatch
