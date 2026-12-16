# Generated Code Do Not Modify
# package org.allbinary.game.layer.geographic.map
class_name MiniMapLayer
extends AllBinaryLayer

const jinterfaces_MiniMapLayer = " GeographicMapCellPositionEventListenerInterface "
const jclassname_MiniMapLayer = "org.allbinary.game.layer.geographic.map.MiniMapLayer"
var allBinaryTiledLayer = null
var geographicMapCellPositionFactory_pMiniMapLayer = null
var list_pMiniMapLayer = null
var basicColorList_pMiniMapLayer = null
var positionList_pMiniMapLayer = null
var animationInterface_pMiniMapLayer = null

func jfields_MiniMapLayer():
    return self

func jinit_MiniMapLayer_2(geographicMapInterface, viewPosition):
    super.jinit_AllBinaryLayer_3(StringUtil.getInstance_0().EMPTY_STRING, Rectangle.new().jinit_Rectangle_3(PointFactory.getInstance_0().createXY_2(0, viewPosition.getY_0()), geographicMapInterface.getAllBinaryTiledLayer_0().getWidth_0(), geographicMapInterface.getAllBinaryTiledLayer_0().getHeight_0()), viewPosition)
    self.jfields_MiniMapLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.geographicMapCellPositionFactory_pMiniMapLayer = geographicMapInterface.getGeographicMapCellPositionFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.animationInterface_pMiniMapLayer = CircleFilledAnimation.new().jinit_CircleFilledAnimation_3(self.allBinaryTiledLayer.getCellWidth_0(), self.allBinaryTiledLayer.getCellHeight_0(), BasicColorFactory.getInstance_0().WHITE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.list_pMiniMapLayer = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.basicColorList_pMiniMapLayer = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.positionList_pMiniMapLayer = BasicArrayListD.new().jinit_BasicArrayListD_0()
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
    var index = self.list_pMiniMapLayer.indexOf_1(colorCompositeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (index >= 0):
        self.list_pMiniMapLayer.removeAt_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.basicColorList_pMiniMapLayer.removeAt_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.positionList_pMiniMapLayer.removeAt_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onGeographicMapCellPositionEvent_1(geographicMapCellPositionEvent):
    var colorCompositeInterface = geographicMapCellPositionEvent.getSource_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layerIndex = J.jint(-1)
    var size = self.list_pMiniMapLayer.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var nextColorCompositeInterface = null
    if true:
        var index = 0
        while (index < size):
            nextColorCompositeInterface = self.list_pMiniMapLayer.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(nextColorCompositeInterface, colorCompositeInterface):
                layerIndex = index
                break
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCellPosition = self.geographicMapCellPositionFactory_pMiniMapLayer.getInstance_1(geographicMapCellPositionEvent.getGeographicMapCellPosition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var point = geographicMapCellPosition.getPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (layerIndex == J.jint(-1)):
        self.list_pMiniMapLayer.add_1(colorCompositeInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var basicColor = colorCompositeInterface.getBasicColorP_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.basicColorList_pMiniMapLayer.add_1(basicColor)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.positionList_pMiniMapLayer.add_1(point)
        if JThrowable.any_pending and JThrowable.pending != null: return
        layerIndex = (((int(self.basicColorList_pMiniMapLayer.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.positionList_pMiniMapLayer.set_2(layerIndex, point)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintDots_1(graphics):
    var localPositionList = self.positionList_pMiniMapLayer
    var localBasicColorList = self.basicColorList_pMiniMapLayer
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
            self.animationInterface_pMiniMapLayer.setBasicColorP_1(basicColor)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.animationInterface_pMiniMapLayer.paintXY_3(graphics, (point.getX_0() + self.x), (point.getY_0() + self.y))
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    self.allBinaryTiledLayer.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    paintDots_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return

