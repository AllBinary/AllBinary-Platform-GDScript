# Generated Code Do Not Modify
# package org.allbinary.game.layer.pickup
class_name RaceTrackPickupLayer
extends PickupLayer

const jinterfaces_RaceTrackPickupLayer = " "
const jclassname_RaceTrackPickupLayer = "org.allbinary.game.layer.pickup.RaceTrackPickupLayer"
var viewPositionEventHandler_pRaceTrackPickupLayer = null
static var NAME = "RaceTrackPickupLayer"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_RaceTrackPickupLayer():
    self.viewPositionEventHandler_pRaceTrackPickupLayer = ViewPositionEventHandler.getInstance_0()
    return self

func jinit_RaceTrackPickupLayer_0():
    super.jinit_PickupLayer_7(RaceTrackPickupLayer.NAME, RemoteInfo.jget_REMOTE_INFO(), 0, CountedPickedUpLayerInterfaceFactory.jget_NULL_COUNTED_PICKUP_LAYER_FACTORY(), NullAnimationFactory.getFactoryInstance_0().getInstance_1(0), Rectangle.new().jinit_Rectangle_3(PointFactory.getInstance_0().ZERO_ZERO, 0, 0), TileLayerPositionIntoViewPosition.new().jinit_TileLayerPositionIntoViewPosition_0())
    self.jfields_RaceTrackPickupLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setTiledLayer_1(tiledLayer):
    var viewPosition = getViewPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    viewPosition.setTiledLayer_1(tiledLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.viewPositionEventHandler_pRaceTrackPickupLayer.addListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setDestroyed_1(destroyed):
    super.setDestroyed_1(destroyed)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if isDestroyed_0():
        self.viewPositionEventHandler_pRaceTrackPickupLayer.removeListener_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

