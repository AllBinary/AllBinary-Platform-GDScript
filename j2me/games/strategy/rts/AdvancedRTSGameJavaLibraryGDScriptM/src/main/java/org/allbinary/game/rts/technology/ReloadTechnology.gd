# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology
class_name ReloadTechnology
extends JObject

const jinterfaces_ReloadTechnology = " RTSInterface "
const jclassname_ReloadTechnology = "org.allbinary.game.rts.technology.ReloadTechnology"
var level_pReloadTechnology = 0
var maxLevel_pReloadTechnology = 0

func jfields_ReloadTechnology():
    return self

func jinit_ReloadTechnology_1(maxLevel):
    super.jinit_JObject_0()
    self.jfields_ReloadTechnology()
    self.maxLevel_pReloadTechnology = maxLevel
    return self

func isCompleted_0():
    return false

func getPercentComplete_0():
    return 0

func getLevel_0():
    return self.level_pReloadTechnology

func getMaxLevel_0():
    return self.maxLevel_pReloadTechnology

func getCost_0():
    return 0

func downgrade_0():
    pass

func getDowngradeCost_0():
    return 0

func isDowngradeable_0():
    return false

func getUpgradeCost_0():
    return (((int(((((int(getLevel_0() * getLevel_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * 1000) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func isUpgradeable_0():
    if (getLevel_0() < getMaxLevel_0()):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func upgrade_0():
    self.level_pReloadTechnology = J.jint(self.level_pReloadTechnology + 1)
    var unitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    unitTechnologySingletonFactory.setReload_1((((int(unitTechnologySingletonFactory.getReload_0() + ((((int(getLevel_0() * 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func isSelfUpgradeable_0():
    return false

