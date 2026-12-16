# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name WaypointCellPositionHistory
extends JObject

const jinterfaces_WaypointCellPositionHistory = " "
const jclassname_WaypointCellPositionHistory = "org.allbinary.game.layer.waypoint.WaypointCellPositionHistory"
var positionList_pWaypointCellPositionHistory = null
var layerList_pWaypointCellPositionHistory = null
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_WaypointCellPositionHistory()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_WaypointCellPositionHistory()
    SINGLETON = value
    return value

static var jclinitstate_WaypointCellPositionHistory = false
static func jclinit_WaypointCellPositionHistory():
    if jclinitstate_WaypointCellPositionHistory:
        return
    jclinitstate_WaypointCellPositionHistory = true
    SINGLETON = WaypointCellPositionHistory.new().jinit_WaypointCellPositionHistory_0()

func jfields_WaypointCellPositionHistory():
    self.positionList_pWaypointCellPositionHistory = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.layerList_pWaypointCellPositionHistory = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_WaypointCellPositionHistory_0():
    jclinit_WaypointCellPositionHistory()
    super.jinit_JObject_0()
    self.jfields_WaypointCellPositionHistory()
    return self

static func getInstance_0():
    jclinit_WaypointCellPositionHistory()
    return WaypointCellPositionHistory.SINGLETON

func add_2(cellPosition, layerInterface):
    self.positionList_pWaypointCellPositionHistory.add_1(cellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.layerList_pWaypointCellPositionHistory.add_1(layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addList_2(list, layerInterface):
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            add_2(list.get_1(index), layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func remove_1(cellPosition):
    var index = self.positionList_pWaypointCellPositionHistory.indexOf_1(cellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (index >= 0):
        self.positionList_pWaypointCellPositionHistory.removeAt_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.layerList_pWaypointCellPositionHistory.removeAt_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeLayer_1(layerInterface):
    var index = 0
    while (index != J.jint(-1)):
        index = self.layerList_pWaypointCellPositionHistory.indexOf_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (index >= 0):
            self.positionList_pWaypointCellPositionHistory.removeAt_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.layerList_pWaypointCellPositionHistory.removeAt_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func clear_0():
    self.positionList_pWaypointCellPositionHistory.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.layerList_pWaypointCellPositionHistory.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func isCellPositionWithDrop_1(cellPosition):
    return self.positionList_pWaypointCellPositionHistory.contains_1(cellPosition)

func anyCellPositionWithDrop_1(list):
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            if isCellPositionWithDrop_1(list.get_1(index)):
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func getLayerInterface_1(cellPosition):
    var index = self.positionList_pWaypointCellPositionHistory.indexOf_1(cellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (index >= 0):
        return self.layerList_pWaypointCellPositionHistory.get_1(index)
    else:
        return AllBinaryLayer.jget_NULL_ALLBINARY_LAYER()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

