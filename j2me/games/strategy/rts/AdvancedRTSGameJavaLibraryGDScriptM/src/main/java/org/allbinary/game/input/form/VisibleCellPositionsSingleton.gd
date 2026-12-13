# Generated Code Do Not Modify
# package org.allbinary.game.input.form
class_name VisibleCellPositionsSingleton
extends JObject

const jinterfaces_VisibleCellPositionsSingleton = " BuildingEventListenerInterface ScrollMapEventListenerInterface "
const jclassname_VisibleCellPositionsSingleton = "org.allbinary.game.input.form.VisibleCellPositionsSingleton"
var stationaryVisibleCellPositions = null
var visibleCellPositions = null
var currentlyVisibleCellPositions = null
var ALL_VISIBLE_TILEDLAYER = null
var simpleTiledLayer = null
var paintSimpleTiledLayer = null
var currentIndex = 0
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
    self.stationaryVisibleCellPositions = NullUtil.getInstance_0().NULL_SHORT_ARRAY_ARRAY
    self.visibleCellPositions = NullUtil.getInstance_0().NULL_SHORT_ARRAY_ARRAY
    self.currentlyVisibleCellPositions = NullUtil.getInstance_0().NULL_SHORT_ARRAY_ARRAY
    self.ALL_VISIBLE_TILEDLAYER = SimpleTiledLayer.new().jinit_SimpleTiledLayer_4(0, 0, 0, 0)
    self.simpleTiledLayer = self.ALL_VISIBLE_TILEDLAYER
    self.paintSimpleTiledLayer = self.ALL_VISIBLE_TILEDLAYER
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
    self.paintSimpleTiledLayer = self.ALL_VISIBLE_TILEDLAYER
    self.currentIndex = 0
    var rows = simpleTiledLayer.getRows_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var columns = simpleTiledLayer.getColumns_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stationaryVisibleCellPositions = J.jnewarray2(rows, columns, 0)
    self.visibleCellPositions = J.jnewarray2(rows, columns, 0)
    self.currentlyVisibleCellPositions = J.jnewarray2(rows, columns, 0)
    setSimpleTiledLayer_1(simpleTiledLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onEvent_1(eventObject):
    ForcedLogUtil.log_2(EventStrings.getInstance_0().PERFORMANCE_MESSAGE, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onBuildingEvent_1(event):
    self.paintSimpleTiledLayer = self.simpleTiledLayer

func onMoveEvent_1(scrollMapEvent):
    move_2(scrollMapEvent.getDx_0(), scrollMapEvent.getDy_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func addStationaryCellPositions_1(list):
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var cellPosition = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.stationaryVisibleCellPositions[cellPosition.getRow_0()][cellPosition.getColumn_0()] = self.stationaryVisibleCellPositions[cellPosition.getRow_0()][cellPosition.getColumn_0()] + 1
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeStationaryCellPositions_1(list):
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var cellPosition = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.stationaryVisibleCellPositions[cellPosition.getRow_0()][cellPosition.getColumn_0()] = self.stationaryVisibleCellPositions[cellPosition.getRow_0()][cellPosition.getColumn_0()] - 1
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    if (self.currentIndex == 0):
        var temp = self.currentlyVisibleCellPositions
        self.currentlyVisibleCellPositions = self.visibleCellPositions
        self.visibleCellPositions = temp
        if true:
            var index = (((int(J.jlen(self.visibleCellPositions) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while (index >= 0):
                if true:
                    var index2 = (((int(J.jlen(self.visibleCellPositions[0]) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    while (index2 >= 0):
                        self.visibleCellPositions[index][index2] = self.stationaryVisibleCellPositions[index][index2]
                        index2 = J.jint(index2 - 1)
                index = J.jint(index - 1)
    self.currentIndex = J.jint(self.currentIndex + 1)
    if (self.currentIndex > 10):
        self.currentIndex = 0

func shouldProcess_0():
    if (self.currentIndex == 0):
        return true
    else:
        return false

func addCellPositions_1(list):
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var cellPosition = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.visibleCellPositions[cellPosition.getRow_0()][cellPosition.getColumn_0()] = self.visibleCellPositions[cellPosition.getRow_0()][cellPosition.getColumn_0()] + 1
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isVisible_1(cellPosition):
    if (self.visibleCellPositions[cellPosition.getRow_0()][cellPosition.getColumn_0()] > 0):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func move_2(dx, dy):
    getSimpleTiledLayer_0().moveDXY_2(dx, dy)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    self.paintSimpleTiledLayer.paint_2(graphics, self.currentlyVisibleCellPositions)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setSimpleTiledLayer_1(simpleTiledLayer):
    self.simpleTiledLayer = simpleTiledLayer

func getSimpleTiledLayer_0():
    return self.simpleTiledLayer

