# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.drop
class_name DropCellPositionHistory
extends JObject

const jinterfaces_DropCellPositionHistory = " "
const jclassname_DropCellPositionHistory = "org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory"
var cellPositionFactory_pDropCellPositionHistory = null
var positionList_pDropCellPositionHistory = null
var layerList_pDropCellPositionHistory = null
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_DropCellPositionHistory()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_DropCellPositionHistory()
    SINGLETON = value
    return value

static var jclinitstate_DropCellPositionHistory = false
static func jclinit_DropCellPositionHistory():
    if jclinitstate_DropCellPositionHistory:
        return
    jclinitstate_DropCellPositionHistory = true
    SINGLETON = DropCellPositionHistory.new().jinit_DropCellPositionHistory_0()

func jfields_DropCellPositionHistory():
    self.cellPositionFactory_pDropCellPositionHistory = CellPositionFactory.getInstance_0()
    self.positionList_pDropCellPositionHistory = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.layerList_pDropCellPositionHistory = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_DropCellPositionHistory_0():
    jclinit_DropCellPositionHistory()
    super.jinit_JObject_0()
    self.jfields_DropCellPositionHistory()
    return self

static func getInstance_0():
    jclinit_DropCellPositionHistory()
    return DropCellPositionHistory.SINGLETON

func add_2(cellPosition, layerInterface):
    self.positionList_pDropCellPositionHistory.add_1(cellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.layerList_pDropCellPositionHistory.add_1(layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addAll_2(list, layerInterface):
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            add_2(list.get_1(index), layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func remove_1(cellPosition):
    var index = self.positionList_pDropCellPositionHistory.indexOf_1(cellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (index >= 0):
        self.positionList_pDropCellPositionHistory.removeAt_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.layerList_pDropCellPositionHistory.removeAt_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeAll_1(layerInterface):
    var index = 0
    while (index != J.jint(-1)):
        index = self.layerList_pDropCellPositionHistory.indexOf_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (index >= 0):
            self.positionList_pDropCellPositionHistory.removeAt_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.layerList_pDropCellPositionHistory.removeAt_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func clear_0():
    self.positionList_pDropCellPositionHistory.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.layerList_pDropCellPositionHistory.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func isCellPositionWithDrop_1(cellPosition):
    return self.positionList_pDropCellPositionHistory.contains_1(cellPosition)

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

func getCellPositionWithDrop_1(list):
    var cellPosition = null
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            cellPosition = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if isCellPositionWithDrop_1(cellPosition):
                return cellPosition
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.cellPositionFactory_pDropCellPositionHistory.NONE

func getLayerInterface_1(cellPosition):
    var index = self.positionList_pDropCellPositionHistory.indexOf_1(cellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (index >= 0):
        return self.layerList_pDropCellPositionHistory.get_1(index)
    else:
        return AllBinaryLayer.jget_NULL_ALLBINARY_LAYER()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

