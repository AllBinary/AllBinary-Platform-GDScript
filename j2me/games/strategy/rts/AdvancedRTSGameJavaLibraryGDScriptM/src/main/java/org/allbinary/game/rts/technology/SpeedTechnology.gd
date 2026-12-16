# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology
class_name SpeedTechnology
extends JObject

const jinterfaces_SpeedTechnology = " RTSInterface "
const jclassname_SpeedTechnology = "org.allbinary.game.rts.technology.SpeedTechnology"
var level_pSpeedTechnology = 0
var maxLevel_pSpeedTechnology = 0

func jfields_SpeedTechnology():
    return self

func jinit_SpeedTechnology_1(maxLevel):
    super.jinit_JObject_0()
    self.jfields_SpeedTechnology()
    self.maxLevel_pSpeedTechnology = maxLevel
    return self

func isCompleted_0():
    return false

func getPercentComplete_0():
    return 0

func getLevel_0():
    return self.level_pSpeedTechnology

func getMaxLevel_0():
    return self.maxLevel_pSpeedTechnology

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
    self.level_pSpeedTechnology = J.jint(self.level_pSpeedTechnology + 1)
    var unitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    unitTechnologySingletonFactory.setSpeed_1((((int(unitTechnologySingletonFactory.getSpeed_0() + ((((int(getLevel_0() * 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func isSelfUpgradeable_0():
    return false

