# Generated Code Do Not Modify
# package org.allbinary.game.layer.geographic.map
class_name MiniMapLayer
extends AllBinaryLayer

const jinterfaces_MiniMapLayer = " GeographicMapCellPositionEventListenerInterface "
const jclassname_MiniMapLayer = "org.allbinary.game.layer.geographic.map.MiniMapLayer"
var allBinaryTiledLayer = null
var geographicMapCellPositionFactory = null
var list = null
var basicColorList = null
var positionList = null
var animationInterface = null

func jfields_MiniMapLayer():
    return self

func jinit_MiniMapLayer_2(geographicMapInterface, viewPosition):
    super.jinit_AllBinaryLayer_3(StringUtil.getInstance_0().EMPTY_STRING, Rectangle.new().jinit_Rectangle_3(PointFactory.getInstance_0().createXY_2(0, viewPosition.getY_0()), geographicMapInterface.getAllBinaryTiledLayer_0().getWidth_0(), geographicMapInterface.getAllBinaryTiledLayer_0().getHeight_0()), viewPosition)
    self.jfields_MiniMapLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.animationInterface = CircleFilledAnimation.new().jinit_CircleFilledAnimation_3(self.allBinaryTiledLayer.getCellWidth_0(), self.allBinaryTiledLayer.getCellHeight_0(), BasicColorFactory.getInstance_0().WHITE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.basicColorList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.positionList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    GeographicMapCellPositionEventHandler.getInstance_0().addListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    self.allBinaryTiledLayer.setPosition_3(self.x, self.y, self.z)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onEvent_1(eventObject):
    ForcedLogUtil.log_2(EventStrings.getInstance_0().PERFORMANCE_MESSAGE, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onRemoveGeographicMapCellPositionEvent_1(geographicMapCellPositionEvent):
    var colorCompositeInterface = geographicMapCellPositionEvent.getSource_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var index = self.list.indexOf_1(colorCompositeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (index >= 0):
        self.list.removeAt_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.basicColorList.removeAt_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.positionList.removeAt_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onGeographicMapCellPositionEvent_1(geographicMapCellPositionEvent):
    var colorCompositeInterface = geographicMapCellPositionEvent.getSource_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layerIndex = (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    var size = self.list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var nextColorCompositeInterface = null
    if true:
        var index = 0
        while (index < size):
            nextColorCompositeInterface = self.list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(nextColorCompositeInterface, colorCompositeInterface):
                layerIndex = index
                break
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCellPosition = self.geographicMapCellPositionFactory.getInstance_1(geographicMapCellPositionEvent.getGeographicMapCellPosition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var point = geographicMapCellPosition.getPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (layerIndex == (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        self.list.add_1(colorCompositeInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var basicColor = colorCompositeInterface.getBasicColorP_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.basicColorList.add_1(basicColor)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.positionList.add_1(point)
        if JThrowable.any_pending and JThrowable.pending != null: return
        layerIndex = (((int(self.basicColorList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.positionList.set_2(layerIndex, point)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintDots_1(graphics):
    var localPositionList = self.positionList
    var localBasicColorList = self.basicColorList
    var length = localPositionList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var point = null
    var basicColor = null
    if true:
        var index = length
        var jfor1 = true
        while true:
            if jfor1:
                jfor1 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp8 = index
            if not ((jtemp8 >= 0)): break
            point = localPositionList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            basicColor = localBasicColorList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            graphics.setColor_1(basicColor.intValue_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.animationInterface.setBasicColorP_1(basicColor)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.animationInterface.paintXY_3(graphics, (point.getX_0() + self.x), (point.getY_0() + self.y))
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    self.allBinaryTiledLayer.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    paintDots_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return

