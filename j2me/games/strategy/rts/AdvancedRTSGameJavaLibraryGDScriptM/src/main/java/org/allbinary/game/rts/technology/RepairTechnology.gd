# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology
class_name RepairTechnology
extends JObject

const jinterfaces_RepairTechnology = " RTSInterface "
const jclassname_RepairTechnology = "org.allbinary.game.rts.technology.RepairTechnology"
var level = 0
var maxLevel = 0

func jfields_RepairTechnology():
    return self

func jinit_RepairTechnology_1(maxLevel):
    super.jinit_JObject_0()
    self.jfields_RepairTechnology()
    self.maxLevel = maxLevel
    return self

func isCompleted_0():
    return false

func getPercentComplete_0():
    return 0

func getLevel_0():
    return self.level

func getMaxLevel_0():
    return self.maxLevel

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
    self.level = J.jint(self.level + 1)
    var unitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    unitTechnologySingletonFactory.setRepair_1((unitTechnologySingletonFactory.getRepair_0() + ((((int(getLevel_0() * 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    if JThrowable.any_pending and JThrowable.pending != null: return

func isSelfUpgradeable_0():
    return false

