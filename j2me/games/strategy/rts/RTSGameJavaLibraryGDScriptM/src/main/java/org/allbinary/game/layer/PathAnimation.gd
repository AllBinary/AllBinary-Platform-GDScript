# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name PathAnimation
extends JAnimation

const jinterfaces_PathAnimation = " "
const jclassname_PathAnimation = "org.allbinary.game.layer.PathAnimation"
var logUtil = null
var linePathAnimation_pPathAnimation = null
var pathFindingLayer_pPathAnimation = null
var allBinaryGameLayerManagerP = null
var startColor_pPathAnimation = null
var middleColor_pPathAnimation = null
var endColor_pPathAnimation = null

func jfields_PathAnimation():
    self.logUtil = LogUtil.getInstance_0()
    self.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance_0()
    self.startColor_pPathAnimation = BasicColorFactory.getInstance_0().RED
    self.middleColor_pPathAnimation = BasicColorFactory.getInstance_0().BLUE
    self.endColor_pPathAnimation = BasicColorFactory.getInstance_0().GREEN
    return self

func jinit_PathAnimation_2(pathFindingLayer, linePathAnimation):
    super.jinit_JAnimation_0()
    self.jfields_PathAnimation()
    self.pathFindingLayer_pPathAnimation = pathFindingLayer
    self.linePathAnimation_pPathAnimation = linePathAnimation
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    self.allBinaryGameLayerManagerP = allBinaryGameLayerManager

func nextFrame_0():
    pass

func paintXY_3(graphics, x, y):
    while true:
        var waypointBehaviorBase = self.pathFindingLayer_pPathAnimation.getWaypointBehavior_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (waypointBehaviorBase != null):
            var geographicMapCellHistory = waypointBehaviorBase.getCurrentGeographicMapCellHistory_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var list = geographicMapCellHistory.getTracked_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var size = list.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (size > 0):
                var geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
                var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
                if JThrowable.any_pending and JThrowable.pending != null: break
                var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
                var nextPoint = null
                var point = null
                var start = (((int(size - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if true:
                    var index = 0
                    while (index < (((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                        if (index == start):
                            setBasicColorP_1(self.startColor_pPathAnimation)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            self.basicSetColorUtil.setBasicColorP3_3(graphics, getBasicColorP_0(), getColor_0())
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        elif geographicMapCellHistory.isVisited_1(geographicMapCellPosition):
                            setBasicColorP_1(self.endColor_pPathAnimation)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            self.basicSetColorUtil.setBasicColorP3_3(graphics, getBasicColorP_0(), getColor_0())
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        else:
                            setBasicColorP_1(self.middleColor_pPathAnimation)
                            if JThrowable.any_pending and JThrowable.pending != null: break
                            self.basicSetColorUtil.setBasicColorP3_3(graphics, getBasicColorP_0(), getColor_0())
                            if JThrowable.any_pending and JThrowable.pending != null: break
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        geographicMapCellPosition = list.get_1(index)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        point = geographicMapCellPosition.getMidPoint_0()
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        geographicMapCellPosition = list.get_1((((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        nextPoint = geographicMapCellPosition.getMidPoint_0()
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        self.linePathAnimation_pPathAnimation.paint_4(graphics, point, nextPoint, tiledLayer)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                        index = J.jint(index + 1)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.putF_3("Cleared Target", self, CanvasStrings.getInstance_0().PAINT)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

