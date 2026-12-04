# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology
class_name HealthTechnology
extends JObject

const jinterfaces_HealthTechnology = " RTSInterface "
const jclassname_HealthTechnology = "org.allbinary.game.rts.technology.HealthTechnology"
var level = 0
var maxLevel = 0

func jfields_HealthTechnology():
    return self

func jinit_HealthTechnology_1(maxLevel):
    super.jinit_JObject_0()
    self.jfields_HealthTechnology()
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
    return J.jint((J.jint(getLevel_0() * getLevel_0())) * 1000)

func isUpgradeable_0():
    if (getLevel_0() < getMaxLevel_0()):
        return true
    else:
        return false
    if JThrowable.pending != null: return false

func upgrade_0():
    self.level = J.jint(self.level + 1)
    var unitTechnologySingletonFactory = UnitTechnologySingletonFactory.getInstance_0()
    if JThrowable.pending != null: return
    unitTechnologySingletonFactory.setHealth_1(J.jint(unitTechnologySingletonFactory.getHealth_0() + (J.jint(getLevel_0() * 100))))
    if JThrowable.pending != null: return

func isSelfUpgradeable_0():
    return false

