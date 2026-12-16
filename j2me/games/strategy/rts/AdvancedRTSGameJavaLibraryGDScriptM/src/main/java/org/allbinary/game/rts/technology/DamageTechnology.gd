# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology
class_name DamageTechnology
extends JObject

const jinterfaces_DamageTechnology = " RTSInterface "
const jclassname_DamageTechnology = "org.allbinary.game.rts.technology.DamageTechnology"
var level_pDamageTechnology = 0
var maxLevel_pDamageTechnology = 0

func jfields_DamageTechnology():
    return self

func jinit_DamageTechnology_1(maxLevel):
    super.jinit_JObject_0()
    self.jfields_DamageTechnology()
    self.maxLevel_pDamageTechnology = maxLevel
    return self

func isCompleted_0():
    return false

func getPercentComplete_0():
    return 0

func getLevel_0():
    return self.level_pDamageTechnology

func getMaxLevel_0():
    return self.maxLevel_pDamageTechnology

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
    self.level_pDamageTechnology = J.jint(self.level_pDamageTechnology + 1)
    var unitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    unitTechnologySingletonFactory.setDamage_1((((int(unitTechnologySingletonFactory.getDamage_0() + ((((int(getLevel_0() * 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func isSelfUpgradeable_0():
    return false

