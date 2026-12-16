# Generated Code Do Not Modify
# package org.allbinary.game.input.form
class_name VisibleCellPositionsSingleton
extends JObject

const jinterfaces_VisibleCellPositionsSingleton = " BuildingEventListenerInterface ScrollMapEventListenerInterface "
const jclassname_VisibleCellPositionsSingleton = "org.allbinary.game.input.form.VisibleCellPositionsSingleton"
var stationaryVisibleCellPositions_pVisibleCellPositionsSingleton = null
var visibleCellPositions_pVisibleCellPositionsSingleton = null
var currentlyVisibleCellPositions_pVisibleCellPositionsSingleton = null
var ALL_VISIBLE_TILEDLAYER = null
var simpleTiledLayer_pVisibleCellPositionsSingleton = null
var paintSimpleTiledLayer_pVisibleCellPositionsSingleton = null
var currentIndex_pVisibleCellPositionsSingleton = 0
static var instance = null
static func jget_instance():
    jclinit_VisibleCellPositionsSingleton()
    return instance
static func jset_instance(value):
    jclinit_VisibleCellPositionsSingleton()
    instance = value
    return value

static var jclinitstate_VisibleCellPositionsSingleton = false
static func jclinit_VisibleCellPositionsSingleton():
    if jclinitstate_VisibleCellPositionsSingleton:
        return
    jclinitstate_VisibleCellPositionsSingleton = true
    instance = VisibleCellPositionsSingleton.new().jinit_VisibleCellPositionsSingleton_0()

func jfields_VisibleCellPositionsSingleton():
    self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton = NullUtil.getInstance_0().NULL_SHORT_ARRAY_ARRAY
    self.visibleCellPositions_pVisibleCellPositionsSingleton = NullUtil.getInstance_0().NULL_SHORT_ARRAY_ARRAY
    self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton = NullUtil.getInstance_0().NULL_SHORT_ARRAY_ARRAY
    self.ALL_VISIBLE_TILEDLAYER = SimpleTiledLayer.new().jinit_SimpleTiledLayer_4(0, 0, 0, 0)
    self.simpleTiledLayer_pVisibleCellPositionsSingleton = self.ALL_VISIBLE_TILEDLAYER
    self.paintSimpleTiledLayer_pVisibleCellPositionsSingleton = self.ALL_VISIBLE_TILEDLAYER
    return self

static func getInstance_0():
    jclinit_VisibleCellPositionsSingleton()
    return VisibleCellPositionsSingleton.instance

func jinit_VisibleCellPositionsSingleton_0():
    jclinit_VisibleCellPositionsSingleton()
    super.jinit_JObject_0()
    self.jfields_VisibleCellPositionsSingleton()
    LocalPlayerBuildingEventHandler.getInstance_0().addListenerInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    ScrollMapEventHandler.getInstance_0().addListenerInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_1(simpleTiledLayer):
    self.paintSimpleTiledLayer_pVisibleCellPositionsSingleton = self.ALL_VISIBLE_TILEDLAYER
    self.currentIndex_pVisibleCellPositionsSingleton = 0
    var rows = simpleTiledLayer.getRows_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var columns = simpleTiledLayer.getColumns_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton = J.jnewarray2(rows, columns, 0)
    self.visibleCellPositions_pVisibleCellPositionsSingleton = J.jnewarray2(rows, columns, 0)
    self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton = J.jnewarray2(rows, columns, 0)
    setSimpleTiledLayer_1(simpleTiledLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onEvent_1(eventObject):
    ForcedLogUtil.log_2(EventStrings.getInstance_0().PERFORMANCE_MESSAGE, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onBuildingEvent_1(event):
    self.paintSimpleTiledLayer_pVisibleCellPositionsSingleton = self.simpleTiledLayer_pVisibleCellPositionsSingleton

func onMoveEvent_1(scrollMapEvent):
    move_2(scrollMapEvent.getDx_0(), scrollMapEvent.getDy_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func addStationaryCellPositions_1(list):
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var cellPosition = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton[cellPosition.getRow_0()][cellPosition.getColumn_0()] = self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton[cellPosition.getRow_0()][cellPosition.getColumn_0()] + 1
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeStationaryCellPositions_1(list):
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var cellPosition = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton[cellPosition.getRow_0()][cellPosition.getColumn_0()] = self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton[cellPosition.getRow_0()][cellPosition.getColumn_0()] - 1
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    if (self.currentIndex_pVisibleCellPositionsSingleton == 0):
        var temp = self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton
        self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton = self.visibleCellPositions_pVisibleCellPositionsSingleton
        self.visibleCellPositions_pVisibleCellPositionsSingleton = temp
        if true:
            var index = (((int(J.jlen(self.visibleCellPositions_pVisibleCellPositionsSingleton) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while (index >= 0):
                if true:
                    var index2 = (((int(J.jlen(self.visibleCellPositions_pVisibleCellPositionsSingleton[0]) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    while (index2 >= 0):
                        self.visibleCellPositions_pVisibleCellPositionsSingleton[index][index2] = self.stationaryVisibleCellPositions_pVisibleCellPositionsSingleton[index][index2]
                        index2 = J.jint(index2 - 1)
                index = J.jint(index - 1)
    self.currentIndex_pVisibleCellPositionsSingleton = J.jint(self.currentIndex_pVisibleCellPositionsSingleton + 1)
    if (self.currentIndex_pVisibleCellPositionsSingleton > 10):
        self.currentIndex_pVisibleCellPositionsSingleton = 0

func shouldProcess_0():
    if (self.currentIndex_pVisibleCellPositionsSingleton == 0):
        return true
    else:
        return false

func addCellPositions_1(list):
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var cellPosition = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.visibleCellPositions_pVisibleCellPositionsSingleton[cellPosition.getRow_0()][cellPosition.getColumn_0()] = self.visibleCellPositions_pVisibleCellPositionsSingleton[cellPosition.getRow_0()][cellPosition.getColumn_0()] + 1
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isVisible_1(cellPosition):
    if (self.visibleCellPositions_pVisibleCellPositionsSingleton[cellPosition.getRow_0()][cellPosition.getColumn_0()] > 0):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func move_2(dx, dy):
    getSimpleTiledLayer_0().moveDXY_2(dx, dy)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    self.paintSimpleTiledLayer_pVisibleCellPositionsSingleton.paint_2(graphics, self.currentlyVisibleCellPositions_pVisibleCellPositionsSingleton)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setSimpleTiledLayer_1(simpleTiledLayer):
    self.simpleTiledLayer_pVisibleCellPositionsSingleton = simpleTiledLayer

func getSimpleTiledLayer_0():
    return self.simpleTiledLayer_pVisibleCellPositionsSingleton

