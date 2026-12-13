# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name WaypointLayer
extends AdvancedRTSGameLayer

const jinterfaces_WaypointLayer = " "
const jclassname_WaypointLayer = "org.allbinary.game.layer.waypoint.WaypointLayer"

func jfields_WaypointLayer():
    return self

func jinit_WaypointLayer_10(remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y):
    super.jinit_AdvancedRTSGameLayer_18(remoteInfo, parentLayer, AdvancedRTSProperties.createProperties_0(), groupInterface, rootName, name, Health.new().jinit_Health_1(1000), NullRTSFormInputFactory.getInstance_0(), animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, TileLayerPositionIntoViewPosition.new().jinit_TileLayerPositionIntoViewPosition_0())
    self.jfields_WaypointLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setCollidableInferface_1(CollidableWaypointBehavior.new().jinit_CollidableWaypointBehavior_1(true))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getWaypointBehavior_0().setWaypoint_1(Waypoint.new().jinit_Waypoint_2(self, AttackSound.getInstance_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setAnimationInterface_1(self.indexedButShouldBeRotationAnimationInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func construct_1(rtsPlayerLayerInterface):
    self.percentCompleteP = 100
    initVisibility_1(rtsPlayerLayerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    if isVisible_0():
        super.paint_1(graphics)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processTick_1(allBinaryLayerManager):
    while true:
        self.indexedButShouldBeRotationAnimationInterface.nextFrame_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "processTick", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func damage_2(damage, damageType):
    pass

func getDamage_1(damageType):
    return 0

func setDestroyed_1(destroyed):
    super.setDestroyed_1(destroyed)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if isDestroyed_0():
        WaypointCellPositionHistory.getInstance_0().removeLayer_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getType_0():
    return WaypointLayer.getStaticType_0()

static func getStaticType_0():
    return 4

func isSelfUpgradeable_0():
    return false

