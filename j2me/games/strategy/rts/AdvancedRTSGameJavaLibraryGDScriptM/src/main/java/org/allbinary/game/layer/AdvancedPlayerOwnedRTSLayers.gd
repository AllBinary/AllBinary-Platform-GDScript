# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name AdvancedPlayerOwnedRTSLayers
extends PlayerOwnedRTSLayers

const jinterfaces_AdvancedPlayerOwnedRTSLayers = " "
const jclassname_AdvancedPlayerOwnedRTSLayers = "org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers"
var unitsList = null
var waypointsList = null
var buildingList = null
var baseList = null
var garrisonList = null
var houseList = null
var labList = null
var factoryList = null

func jfields_AdvancedPlayerOwnedRTSLayers():
    self.unitsList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.waypointsList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.buildingList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.baseList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.garrisonList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.houseList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.labList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.factoryList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_AdvancedPlayerOwnedRTSLayers_0():
    super.jinit_PlayerOwnedRTSLayers_0()
    self.jfields_AdvancedPlayerOwnedRTSLayers()
    return self

func addUnit_1(rtsLayer):
    self.unitsList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addWaypoint_1(rtsLayer):
    self.waypointsList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addBase_1(rtsLayer):
    self.baseList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buildingList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addGarrison_1(rtsLayer):
    self.garrisonList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buildingList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addHouse_1(rtsLayer):
    self.houseList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buildingList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addLab_1(rtsLayer):
    self.labList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buildingList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addFactory_1(rtsLayer):
    self.factoryList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buildingList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeUnit_1(gameLayer):
    self.unitsList.remove_1(gameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.remove_1(gameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeWaypoint_1(gameLayer):
    self.waypointsList.remove_1(gameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.remove_1(gameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getUnitsList_0():
    return self.unitsList

func getWaypointsList_0():
    return self.waypointsList

func getBaseList_0():
    return self.baseList

func getGarrisonList_0():
    return self.garrisonList

func getHouseList_0():
    return self.houseList

func getLabList_0():
    return self.labList

func getFactoryList_0():
    return self.factoryList

func getTotalBuildings_0():
    return (((int((((int((((int((((int(self.baseList.size_0() + self.garrisonList.size_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.houseList.size_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.labList.size_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.factoryList.size_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func removeBuilding_1(layerInterface):
    self.buildingList.add_1(layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if getBaseList_0().remove_1(layerInterface):
        self.rtsLayerList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif getFactoryList_0().remove_1(layerInterface):
        self.rtsLayerList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif getGarrisonList_0().remove_1(layerInterface):
        self.rtsLayerList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif getLabList_0().remove_1(layerInterface):
        self.rtsLayerList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif getHouseList_0().remove_1(layerInterface):
        self.rtsLayerList.remove_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(super.toString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Bases: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getBaseList_0().size_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Factory: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getFactoryList_0().size_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Garrison: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getGarrisonList_0().size_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Labs: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getLabList_0().size_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Houses: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getHouseList_0().size_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Waypoints: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getWaypointsList_0().size_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Units: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getUnitsList_0().size_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func getBuildingList_0():
    return self.buildingList

