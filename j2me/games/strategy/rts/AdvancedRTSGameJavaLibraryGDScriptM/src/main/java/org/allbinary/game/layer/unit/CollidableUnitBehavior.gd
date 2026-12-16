# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
class_name CollidableUnitBehavior
extends CollidableRTSBehavior

const jinterfaces_CollidableUnitBehavior = " "
const jclassname_CollidableUnitBehavior = "org.allbinary.game.layer.unit.CollidableUnitBehavior"
var layerPartialCellPositionsUtil_pCollidableUnitBehavior = null
var simpleSteeringVisitor_pCollidableUnitBehavior = null

func jfields_CollidableUnitBehavior():
    self.layerPartialCellPositionsUtil_pCollidableUnitBehavior = LayerPartialCellPositionsUtil.getInstance_0()
    self.simpleSteeringVisitor_pCollidableUnitBehavior = SimpleSteeringVisitor.jnew(self).jinit_SimpleSteeringVisitor_0()
    return self

func jinit_CollidableUnitBehavior_1(collidable):
    super.jinit_CollidableRTSBehavior_1(collidable)
    self.jfields_CollidableUnitBehavior()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func collideNone_2(ownerLayer, collidableInterfaceCompositeInterface):
    chase_2(ownerLayer, collidableInterfaceCompositeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rtsLayer = collidableInterfaceCompositeInterface
    if (rtsLayer.getType_0() == UnitLayer.getStaticType_0()):
        collideUnit_2(ownerLayer, rtsLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func steer_2(ownerLayer, collidableInterfaceCompositeInterface):
    var ownerUnitLayer = ownerLayer
    var unitLayer = collidableInterfaceCompositeInterface
    var angleInfo2 = unitLayer.getRotationAnimationInterface_0().getAngleInfoP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var angleInfo = ownerUnitLayer.getRotationAnimationInterface_0().getAngleInfoP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var angle = (((int(angleInfo.getAngle_0() - angleInfo2.getAngle_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((angle < 90) or (angle > 270)):
        return true
    elif ((angle >= 90) or (angle <= 270)):
        ownerUnitLayer.getGameKeyEventList_0().add_1(GameKeyEventFactory.getInstance_0().getInstanceForKey_2(ownerUnitLayer, Canvas.jget_RIGHT()))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    JThrowable.jraise(Exception.new().jinit_Exception_1("Error"))
    return false

func chase_2(ownerLayer, collidableInterfaceCompositeInterface):
    var rtsLayer = collidableInterfaceCompositeInterface
    if (rtsLayer.getType_0() == UnitLayer.getStaticType_0()):
        if (not self.simpleSteeringVisitor_pCollidableUnitBehavior.getList_0().contains_1(collidableInterfaceCompositeInterface)):
            self.simpleSteeringVisitor_pCollidableUnitBehavior.getList_0().add_1(collidableInterfaceCompositeInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var ownerUnitLayer = ownerLayer
        var list = ownerUnitLayer.getUnitWaypointBehavior_0().getSteeringVisitorList_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not list.contains_1(self.simpleSteeringVisitor_pCollidableUnitBehavior)):
            list.add_1(self.simpleSteeringVisitor_pCollidableUnitBehavior)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func collideUnit_2(ownerLayer, unitLayer):
    var ownerUnitLayer = ownerLayer
    var partialPositionList = UnitLayer.getPartialpositionlist_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCompositeInterface = ownerUnitLayer.allBinaryGameLayerManagerP
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    var basicGeographicMap = geographicMapInterface
    var dropCellPositionHistory = DropCellPositionHistory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var tiledLayerUtil = TiledLayerUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var tiledLayer = basicGeographicMap.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((ownerLayer.getXP_0() < unitLayer.getXP_0()) and (ownerLayer.getX2_0() > unitLayer.getXP_0())):
        var diff = (((int(ownerLayer.getWidth_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.layerPartialCellPositionsUtil_pCollidableUnitBehavior.getAllDXY_5(basicGeographicMap, ownerLayer, J.jint(-diff), 0, partialPositionList)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not dropCellPositionHistory.anyCellPositionWithDrop_1(partialPositionList)):
            var x = (((int(unitLayer.getXP_0() - diff) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var y = ownerLayer.getYP_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            x = tiledLayerUtil.keepOnMapX_3(tiledLayer, x, ownerLayer.getWidth_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            y = tiledLayerUtil.keepOnMapY_3(tiledLayer, y, ownerLayer.getHeight_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            ownerLayer.setPosition_3(x, y, ownerLayer.getZP_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.layerPartialCellPositionsUtil_pCollidableUnitBehavior.getAllDXY_5(basicGeographicMap, unitLayer, diff, 0, partialPositionList)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not dropCellPositionHistory.anyCellPositionWithDrop_1(partialPositionList)):
            var x = (((int(unitLayer.getXP_0() + diff) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var y = unitLayer.getYP_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            x = tiledLayerUtil.keepOnMapX_3(tiledLayer, x, unitLayer.getWidth_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            y = tiledLayerUtil.keepOnMapY_3(tiledLayer, y, unitLayer.getHeight_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            unitLayer.setPosition_3(x, y, unitLayer.getZP_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((ownerLayer.getYP_0() < unitLayer.getYP_0()) and (ownerLayer.getY2_0() > unitLayer.getYP_0())):
        var diff = (((int(ownerLayer.getHeight_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.layerPartialCellPositionsUtil_pCollidableUnitBehavior.getAllDXY_5(basicGeographicMap, ownerLayer, 0, J.jint(-diff), partialPositionList)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not dropCellPositionHistory.anyCellPositionWithDrop_1(partialPositionList)):
            var x = ownerLayer.getXP_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var y = (((int(unitLayer.getYP_0() - diff) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
            x = tiledLayerUtil.keepOnMapX_3(tiledLayer, x, ownerLayer.getWidth_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            y = tiledLayerUtil.keepOnMapY_3(tiledLayer, y, ownerLayer.getHeight_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            ownerLayer.setPosition_3(x, y, ownerLayer.getZP_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.layerPartialCellPositionsUtil_pCollidableUnitBehavior.getAllDXY_5(basicGeographicMap, unitLayer, 0, diff, partialPositionList)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not dropCellPositionHistory.anyCellPositionWithDrop_1(partialPositionList)):
            var x = unitLayer.getXP_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var y = (((int(unitLayer.getYP_0() + diff) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
            x = tiledLayerUtil.keepOnMapX_3(tiledLayer, x, unitLayer.getWidth_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            y = tiledLayerUtil.keepOnMapY_3(tiledLayer, y, unitLayer.getHeight_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            unitLayer.setPosition_3(x, y, unitLayer.getZP_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
class SimpleSteeringVisitor extends SteeringVisitor:
    const jinterfaces_SimpleSteeringVisitor = " "
    const jclassname_SimpleSteeringVisitor = "org.allbinary.game.layer.unit.SimpleSteeringVisitor"
    var jouter = null
    static func jnew(o):
        var r = SimpleSteeringVisitor.new()
        r.jouter = o
        return r
    
    func jfields_SimpleSteeringVisitor():
        return self
    
    func jinit_SimpleSteeringVisitor_0():
        super.jinit_SteeringVisitor_0()
        self.jfields_SimpleSteeringVisitor()
        return self
    
    func visit_1(anyType):
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        while true:
            var ownerLayer = anyType
            if (getList_0().size_0() > 0):
                var allbinaryLayer = getList_0().get_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var clear = self.jouter.steer_2(ownerLayer, allbinaryLayer)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if clear:
                    getList_0().clear_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var jreturnN109787 = NullUtil.getInstance_0().NULL_OBJECT
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return jreturnN109787
                if JThrowable.any_pending and JThrowable.pending != null: break
                var jreturnN109818 = BooleanFactory.getInstance_0().TRUE
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN109818
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN109849 = NullUtil.getInstance_0().NULL_OBJECT
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN109849
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonStrings.EXCEPTION, self, "visit", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            return NullUtil.getInstance_0().NULL_OBJECT
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

