# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name RTSLayerUtil
extends JObject

const jinterfaces_RTSLayerUtil = " "
const jclassname_RTSLayerUtil = "org.allbinary.game.layer.RTSLayerUtil"
var logUtil = null
var groupCommonFactory = null
var MAX_RELOAD_TIME = 0
static var instance = null
static func jget_instance():
    jclinit_RTSLayerUtil()
    return instance
static func jset_instance(value):
    jclinit_RTSLayerUtil()
    instance = value
    return value

static var jclinitstate_RTSLayerUtil = false
static func jclinit_RTSLayerUtil():
    if jclinitstate_RTSLayerUtil:
        return
    jclinitstate_RTSLayerUtil = true
    instance = RTSLayerUtil.new().jinit_RTSLayerUtil_0()

func jfields_RTSLayerUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.groupCommonFactory = GroupCommonFactory.getInstance_0()
    self.MAX_RELOAD_TIME = J.jdiv(Integer.MAX_VALUE, 100000)
    return self

func jinit_RTSLayerUtil_0():
    jclinit_RTSLayerUtil()
    super.jinit_JObject_0()
    self.jfields_RTSLayerUtil()
    return self

static func getInstance_0():
    jclinit_RTSLayerUtil()
    return RTSLayerUtil.instance

func createWeaponProperties_3(weaponProperties, currentLevel, lastLevel):
    var reloadTime = weaponProperties.getReloadTime_0()
    if JThrowable.pending != null: return J.jnil()
    if (lastLevel > currentLevel):
        reloadTime = (reloadTime + 50)
    elif (lastLevel < currentLevel):
        reloadTime = (reloadTime - 50)
    var newWeaponProperties = WeaponProperties.new().jinit_WeaponProperties_5(reloadTime, weaponProperties.getTargetingTime_0(), weaponProperties.getSpeed_0().getUnscaled_0(), J.jint(J.jdiv(weaponProperties.getDamage_0(), lastLevel) * currentLevel), weaponProperties.getDissipation_0())
    if JThrowable.pending != null: return J.jnil()
    return newWeaponProperties

func downgrade_1(rtsLayer):
    rtsLayer.setLevel_1(J.jint(rtsLayer.getLevel_0() - 1))
    if JThrowable.pending != null: return
    var partInterfaceArray = rtsLayer.getPartInterfaceArray_0()
    if JThrowable.pending != null: return
    var size = J.jlen(partInterfaceArray)
    var partInterface = null
    if true:
        var index = size
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp2 = index
            if not ((jtemp2 >= 0)): break
            partInterface = partInterfaceArray[index]
            partInterface.setWeaponProperties_1(createWeaponProperties_3(partInterface.getWeaponProperties_0(), rtsLayer.getLevel_0(), J.jint(rtsLayer.getLevel_0() + 1)))
            if JThrowable.pending != null: return
    if JThrowable.pending != null: return
    rtsLayer.select_0()
    if JThrowable.pending != null: return

func upgrade_1(rtsLayer):
    rtsLayer.setLevel_1(J.jint(rtsLayer.getLevel_0() + 1))
    if JThrowable.pending != null: return
    var partInterfaceArray = rtsLayer.getPartInterfaceArray_0()
    if JThrowable.pending != null: return
    var size = J.jlen(partInterfaceArray)
    var partInterface = null
    if true:
        var index = size
        var jfor1 = true
        while true:
            if jfor1:
                jfor1 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp3 = index
            if not ((jtemp3 >= 0)): break
            partInterface = partInterfaceArray[index]
            partInterface.setWeaponProperties_1(createWeaponProperties_3(partInterface.getWeaponProperties_0(), rtsLayer.getLevel_0(), J.jint(rtsLayer.getLevel_0() - 1)))
            if JThrowable.pending != null: return
    if JThrowable.pending != null: return
    rtsLayer.select_0()
    if JThrowable.pending != null: return

func getCostExponential_1(cost):
    return (J.jdiv((((cost * cost) * cost)), ((cost * 1000))))

func getWeaponPropertiesCost_1(weaponProperties):
    var cost = ((J.jint(weaponProperties.getDamage_0() + weaponProperties.getRange_0()) + (((J.jdiv(self.MAX_RELOAD_TIME, weaponProperties.getReloadTime_0())) >> (1 & 63)))))
    if JThrowable.pending != null: return 0
    cost = getCostExponential_1(cost)
    if JThrowable.pending != null: return 0
    return J.jint(cost)

func getCost_1(rtsLayer):
    var total = 0
    var partInterfaceArray = rtsLayer.getPartInterfaceArray_0()
    if JThrowable.pending != null: return 0
    var size = J.jlen(partInterfaceArray)
    var partInterface = null
    var weaponProperties = null
    if true:
        var index = J.jint(size - 1)
        while (index >= 0):
            partInterface = partInterfaceArray[index]
            weaponProperties = partInterface.getWeaponProperties_0()
            if JThrowable.pending != null: return 0
            total = J.jint(total + getWeaponPropertiesCost_1(weaponProperties))
            if JThrowable.pending != null: return 0
            index = J.jint(index - 1)
    if JThrowable.pending != null: return 0
    return total

func getDowngradeCost_1(rtsLayer):
    var partInterfaceArray = rtsLayer.getPartInterfaceArray_0()
    if JThrowable.pending != null: return 0
    var size = J.jlen(partInterfaceArray)
    var downgradeCost = 0
    var partInterface = null
    var weaponProperties = null
    var downgradeWeaponCost = 0
    var currentWeaponCost = 0
    if true:
        var index = J.jint(size - 1)
        while (index >= 0):
            partInterface = partInterfaceArray[index]
            weaponProperties = partInterface.getWeaponProperties_0()
            if JThrowable.pending != null: return 0
            downgradeWeaponCost = getWeaponPropertiesCost_1(createWeaponProperties_3(weaponProperties, J.jint(rtsLayer.getLevel_0() - 1), rtsLayer.getLevel_0()))
            if JThrowable.pending != null: return 0
            currentWeaponCost = getWeaponPropertiesCost_1(weaponProperties)
            if JThrowable.pending != null: return 0
            downgradeCost = J.jint(downgradeCost + (J.jint(currentWeaponCost - downgradeWeaponCost)))
            index = J.jint(index - 1)
    if JThrowable.pending != null: return 0
    downgradeCost = J.jdiv(J.jint(downgradeCost * 9), 10)
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1("Total Cost: ").appendint_1(downgradeCost).toString_0(), self, "getDowngradeCost")
    if JThrowable.pending != null: return 0
    return downgradeCost

func getUpgradeCost_1(rtsLayer):
    var upgradeCost = 0
    var partInterfaceArray = rtsLayer.getPartInterfaceArray_0()
    if JThrowable.pending != null: return 0
    var size = J.jlen(partInterfaceArray)
    var partInterface = null
    var weaponProperties = null
    var upgradedWeaponCost = 0
    var currentWeaponCost = 0
    if true:
        var index = J.jint(size - 1)
        while (index >= 0):
            partInterface = partInterfaceArray[index]
            weaponProperties = partInterface.getWeaponProperties_0()
            if JThrowable.pending != null: return 0
            upgradedWeaponCost = getWeaponPropertiesCost_1(createWeaponProperties_3(weaponProperties, J.jint(rtsLayer.getLevel_0() + 1), rtsLayer.getLevel_0()))
            if JThrowable.pending != null: return 0
            currentWeaponCost = getWeaponPropertiesCost_1(weaponProperties)
            if JThrowable.pending != null: return 0
            upgradeCost = J.jint(upgradeCost + (J.jint(upgradedWeaponCost - currentWeaponCost)))
            index = J.jint(index - 1)
    if JThrowable.pending != null: return 0
    self.logUtil.putF_3(StringMaker.new().jinit_StringMaker_0().append_1("Total Cost: ").appendint_1(upgradeCost).toString_0(), self, "getUpgradeCost")
    if JThrowable.pending != null: return 0
    return upgradeCost

func destroyAndClear_1(list):
    var rtsLayer = null
    if true:
        var index = J.jint(list.size_0() - 1)
        while (index >= 0):
            rtsLayer = list.get_1(index)
            if JThrowable.pending != null: return
            rtsLayer.setDestroyed_1(true)
            if JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.pending != null: return
    list.clear_0()
    if JThrowable.pending != null: return

func createFakeRTSLayerHashtable_1(baseRaceTrackGeographicMap):
    var hashtable = StdUtil.getInstance_0().createHashtable_0()
    if JThrowable.pending != null: return J.jnil()
    var layerManager = FakeLayerManager.new().jinit_FakeLayerManager_1(GameInfo.jget_NONE())
    if JThrowable.pending != null: return J.jnil()
    layerManager.setGeographicMapInterface_1([baseRaceTrackGeographicMap])
    if JThrowable.pending != null: return J.jnil()
    hashtable.put_2(AllBinaryGameLayerManager.jget_ID(), layerManager)
    if JThrowable.pending != null: return J.jnil()
    hashtable.put_2(DirectionFactory.getInstance_0().NAME, DirectionFactory.getInstance_0().LEFT)
    if JThrowable.pending != null: return J.jnil()
    hashtable.put_2(self.groupCommonFactory.ID, BasicGroupFactory.getInstance_0().NONE_ARRAY)
    if JThrowable.pending != null: return J.jnil()
    return hashtable

