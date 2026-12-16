# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name AdvancedPlayerOwnedRTSLayers
extends PlayerOwnedRTSLayers

const jinterfaces_AdvancedPlayerOwnedRTSLayers = " "
const jclassname_AdvancedPlayerOwnedRTSLayers = "org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers"
var unitsList_pAdvancedPlayerOwnedRTSLayers = null
var waypointsList_pAdvancedPlayerOwnedRTSLayers = null
var buildingList_pAdvancedPlayerOwnedRTSLayers = null
var baseList_pAdvancedPlayerOwnedRTSLayers = null
var garrisonList_pAdvancedPlayerOwnedRTSLayers = null
var houseList_pAdvancedPlayerOwnedRTSLayers = null
var labList_pAdvancedPlayerOwnedRTSLayers = null
var factoryList_pAdvancedPlayerOwnedRTSLayers = null

func jfields_AdvancedPlayerOwnedRTSLayers():
    self.unitsList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.waypointsList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.buildingList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.baseList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.garrisonList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.houseList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.labList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.factoryList_pAdvancedPlayerOwnedRTSLayers = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_AdvancedPlayerOwnedRTSLayers_0():
    super.jinit_PlayerOwnedRTSLayers_0()
    self.jfields_AdvancedPlayerOwnedRTSLayers()
    return self

func addUnit_1(rtsLayer):
    self.unitsList_pAdvancedPlayerOwnedRTSLayers.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addWaypoint_1(rtsLayer):
    self.waypointsList_pAdvancedPlayerOwnedRTSLayers.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addBase_1(rtsLayer):
    self.baseList_pAdvancedPlayerOwnedRTSLayers.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buildingList_pAdvancedPlayerOwnedRTSLayers.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addGarrison_1(rtsLayer):
    self.garrisonList_pAdvancedPlayerOwnedRTSLayers.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buildingList_pAdvancedPlayerOwnedRTSLayers.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addHouse_1(rtsLayer):
    self.houseList_pAdvancedPlayerOwnedRTSLayers.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buildingList_pAdvancedPlayerOwnedRTSLayers.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addLab_1(rtsLayer):
    self.labList_pAdvancedPlayerOwnedRTSLayers.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buildingList_pAdvancedPlayerOwnedRTSLayers.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addFactory_1(rtsLayer):
    self.factoryList_pAdvancedPlayerOwnedRTSLayers.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buildingList_pAdvancedPlayerOwnedRTSLayers.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.add_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeUnit_1(gameLayer):
    self.unitsList_pAdvancedPlayerOwnedRTSLayers.remove_1(gameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.remove_1(gameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeWaypoint_1(gameLayer):
    self.waypointsList_pAdvancedPlayerOwnedRTSLayers.remove_1(gameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLayerList.remove_1(gameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getUnitsList_0():
    return self.unitsList_pAdvancedPlayerOwnedRTSLayers

func getWaypointsList_0():
    return self.waypointsList_pAdvancedPlayerOwnedRTSLayers

func getBaseList_0():
    return self.baseList_pAdvancedPlayerOwnedRTSLayers

func getGarrisonList_0():
    return self.garrisonList_pAdvancedPlayerOwnedRTSLayers

func getHouseList_0():
    return self.houseList_pAdvancedPlayerOwnedRTSLayers

func getLabList_0():
    return self.labList_pAdvancedPlayerOwnedRTSLayers

func getFactoryList_0():
    return self.factoryList_pAdvancedPlayerOwnedRTSLayers

func getTotalBuildings_0():
    return (((int((((int((((int((((int(self.baseList_pAdvancedPlayerOwnedRTSLayers.size_0() + self.garrisonList_pAdvancedPlayerOwnedRTSLayers.size_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.houseList_pAdvancedPlayerOwnedRTSLayers.size_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.labList_pAdvancedPlayerOwnedRTSLayers.size_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.factoryList_pAdvancedPlayerOwnedRTSLayers.size_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func removeBuilding_1(layerInterface):
    self.buildingList_pAdvancedPlayerOwnedRTSLayers.add_1(layerInterface)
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
    return self.buildingList_pAdvancedPlayerOwnedRTSLayers

