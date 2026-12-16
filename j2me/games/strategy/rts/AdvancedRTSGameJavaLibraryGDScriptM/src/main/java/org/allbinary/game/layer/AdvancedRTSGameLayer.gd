# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name AdvancedRTSGameLayer
extends RTSLayer

const jinterfaces_AdvancedRTSGameLayer = " DestroyedEventListenerInterface "
const jclassname_AdvancedRTSGameLayer = "org.allbinary.game.layer.AdvancedRTSGameLayer"
var shakeListener = null
var vibration = null
var duration = 0
var parentLayer_pAdvancedRTSGameLayer = null
var waypointBehaviorBase = null

func jfields_AdvancedRTSGameLayer():
    self.parentLayer_pAdvancedRTSGameLayer = NullPathFindingLayer.jget_NULL_PATH_FINDING_LAYER()
    self.waypointBehaviorBase = NullTickable.getInstance_0()
    return self

static func createSimulated_0():
    var nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return AdvancedRTSGameLayer.new().jinit_AdvancedRTSGameLayer_18(RemoteInfo.jget_REMOTE_INFO(), NullPathFindingLayer.jget_NULL_PATH_FINDING_LAYER(), AdvancedRTSProperties.createPropertiesSimulated_0(), GroupFactory.getInstance_0().NULL_GROUP_ARRAY, StringUtil.getInstance_0().EMPTY_STRING, StringUtil.getInstance_0().EMPTY_STRING, Health.jget_NULL_HEALTH(), NullRTSFormInputFactory.getInstance_0(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance_0(), RectangleFactory.jget_SINGLETON(), 0, 0, TileLayerPositionIntoViewPosition.new().jinit_TileLayerPositionIntoViewPosition_0())

func jinit_AdvancedRTSGameLayer_18(remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition):
    super.jinit_RTSLayer_16(remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
    self.jfields_AdvancedRTSGameLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setVisible_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setWaypointBehavior_1(WaypointBehaviorBase.new().jinit_WaypointBehaviorBase_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.shakeListener = advancedRTSProperties.shakeListener
    self.vibration = advancedRTSProperties.vibration
    self.duration = advancedRTSProperties.duration
    setParentLayer_1(parentLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func updateWaypointBehavior_1(geographicMapInterface):
    super.updateWaypointBehavior_1(geographicMapInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getWaypointBehavior_0().getWaypoint_0().setAllBinaryGameLayerManager_1(self.allBinaryGameLayerManagerP)
    if JThrowable.any_pending and JThrowable.pending != null: return

func initVisibility_1(rtsPlayerLayerInterface):
    var advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface
    if (advancedRTSPlayerLayerInterface.isLocalPlayer_0() or J.jsame(advancedRTSPlayerLayerInterface.getGameType_0(), GameTypeFactory.getInstance_0().BOT)):
        setVisible_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        setVisible_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func construct_1(rtsPlayerLayerInterface):
    super.construct_1(rtsPlayerLayerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    initVisibility_1(rtsPlayerLayerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BuildingEventHandler.getInstance_0().addListenerInterface_1(getWaypointBehavior_0().getWaypoint_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func setDestroyed_1(destroyed):
    super.setDestroyed_1(destroyed)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if isDestroyed_0():
        BuildingEventHandler.getInstance_0().removeListener_1(getWaypointBehavior_0().getWaypoint_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        BuildingEventHandler.getInstance_0().removeListener_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
        DestroyedEventHandler.getInstance_0().addListener_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
        RTSLayerUtil.getInstance_0().destroyAndClear_1(getWaypointBehavior_0().getOwnedWaypointList_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getParentLayer_0():
    return self.parentLayer_pAdvancedRTSGameLayer

func setParentLayer_1(parentLayer):
    self.parentLayer_pAdvancedRTSGameLayer = parentLayer

func getWaypointBehavior_0():
    return self.waypointBehaviorBase

func setWaypointBehavior_1(unitWaypointHelper):
    self.waypointBehaviorBase = unitWaypointHelper

func getWaypointLogHelper_0():
    return self.waypointLogHelperP

func getWaypoint2LogHelper_0():
    return self.waypoint2LogHelperP

func getWaypointRunnableLogHelper_0():
    return self.waypointRunnableLogHelperP

func shouldAddWaypointFromBuilding_0():
    if not J.jsame(self.parentLayer_pAdvancedRTSGameLayer, NullPathFindingLayer.jget_NULL_PATH_FINDING_LAYER()):
        var parentAdvancedRTSGameLayer = self.parentLayer_pAdvancedRTSGameLayer
        if (parentAdvancedRTSGameLayer.getType_0() != 1):
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func isWaypointListEmptyOrOnlyTargets_0():
    if (getType_0() != 1):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func buildingChase_2(allbinaryLayer, cellPosition):
    var geographicMapCellPosition = getCurrentGeographicMapCellPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var buildingDirection = GeographicMapDirectionUtil.getInstance_0().getDirectionFromCellPositionToAdjacentCellPosition_2(geographicMapCellPosition, cellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var angleInfo = getRotationAnimationInterface_0().getAngleInfoP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var angle = FrameUtil.getInstance_0().adjustAngleToFrameAngle_1((((int(angleInfo.getAngle_0() + 90) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var gameKeyEventFactory = GameKeyEventFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if J.jsame(buildingDirection, DirectionFactory.getInstance_0().UP):
        self.rtsLayer2LogHelper.buildingAbove_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if ((angle > 180) and (angle < 360)):
            self.rtsLayer2LogHelper.buildingChaseLeft_2(self, angle)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(self, Canvas.jget_LEFT()))
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (angle <= 190):
                return true
        else:
            self.rtsLayer2LogHelper.buildingChaseRight_2(self, angle)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(self, Canvas.jget_RIGHT()))
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (angle >= 170):
                return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
    elif J.jsame(buildingDirection, DirectionFactory.getInstance_0().DOWN):
        self.rtsLayer2LogHelper.buildingDown_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if ((angle > 180) and (angle < 360)):
            self.rtsLayer2LogHelper.buildingChaseLeft_2(self, angle)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(self, Canvas.jget_RIGHT()))
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (angle > 315):
                return true
        else:
            self.rtsLayer2LogHelper.buildingChaseRight_2(self, angle)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(self, Canvas.jget_LEFT()))
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (angle < 45):
                return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
    elif J.jsame(buildingDirection, DirectionFactory.getInstance_0().LEFT):
        self.rtsLayer2LogHelper.buildingLeft_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if ((angle > 90) and (angle < 270)):
            self.rtsLayer2LogHelper.buildingChaseDown_2(self, angle)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(self, Canvas.jget_LEFT()))
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (angle < 135):
                return true
        else:
            self.rtsLayer2LogHelper.buildingChaseUp_2(self, angle)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(self, Canvas.jget_RIGHT()))
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (angle > 45):
                return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
    elif J.jsame(buildingDirection, DirectionFactory.getInstance_0().RIGHT):
        self.rtsLayer2LogHelper.buildingRight_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if ((angle > 90) and (angle < 270)):
            self.rtsLayer2LogHelper.buildingChaseDown_2(self, angle)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(self, Canvas.jget_RIGHT()))
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (angle > 225):
                return true
        else:
            self.rtsLayer2LogHelper.buildingChaseUp_2(self, angle)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(self, Canvas.jget_LEFT()))
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if ((angle < 315) and (angle > 180)):
                return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
    else:
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func getSurroundingGeographicMapCellPositionList_0():
    var geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.geographicMapCellPositionAreaBase.update_1(geographicMapInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0()

func setSelected_1(selected):
    super.setSelected_1(selected)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.debug:
        if selected:
            self.waypointLogHelperP = WaypointSelectedLogHelper.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.waypoint2LogHelperP = Waypoint2SelectedLogHelper.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.waypointRunnableLogHelperP = WaypointRunnableSelectedLogHelper.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            self.waypointLogHelperP = WaypointLogHelper.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.waypoint2LogHelperP = Waypoint2LogHelper.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.waypointRunnableLogHelperP = WaypointRunnableLogHelper.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onDestroyed_1(destroyedEvent):
    while true:
        var layerInterface = destroyedEvent.getLayerInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if J.jsame(layerInterface, self):
            DestroyedEventHandler.getInstance_0().removeListener_1(self)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var waypoint = getWaypointBehavior_0().getWaypoint_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            waypoint.reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "onDestroyed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

