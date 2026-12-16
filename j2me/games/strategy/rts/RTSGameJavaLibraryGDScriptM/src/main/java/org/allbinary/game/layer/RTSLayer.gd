# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name RTSLayer
extends MultiPlayerGameLayer

const jinterfaces_RTSLayer = " TickableInterface GameInputInterface GameKeyEventSourceInterface RTSInterface PathFindingLayerInterface "
const jclassname_RTSLayer = "org.allbinary.game.layer.RTSLayer"
var debug = true
var showMoreCaptionStates = false
var inputProcessorArray = null
var rtsLayer2LogHelper = null
var waypointLogHelperP = null
var waypoint2LogHelperP = null
var waypointRunnableLogHelperP = null
var rtsFormInput_pRTSLayer = null
var verticleBuildAnimationInterface_pRTSLayer = null
var rangeAnimation = null
var initRangeAnimation = null
var sensorRangeAnimation = null
var initSensorRangeAnimation = null
var baseAnimationInterface = null
var buildFrameTimeHelper_pRTSLayer = null
var buildAnimationInterface_pRTSLayer = null
var animationInterface_pRTSLayer = null
var initAnimationInterface = null
var indexedButShouldBeRotationAnimationInterface = null
var emptyAnimationInterface = null
var destroyAnimationInterface = null
var fireTimeHelper = null
var rootName_pRTSLayer = null
var hashtable = null
var BUILD_VALUE_pRTSLayer = 63
var geographicMapCellPositionAreaBase = null
var healthInterface_pRTSLayer = null
var level_pRTSLayer = 1
var maxLevel_pRTSLayer = 1
var hackVerticleBuild_pRTSLayer = 0
var slightAngle = 0
var percentCompleteP = 0
var destroyed_pRTSLayer = false
var selected_pRTSLayer = false
var rtsLayerUtil_pRTSLayer = null
var layerDistanceUtil_pRTSLayer = null
static var id = 0
static func jget_id():
    return id
static func jset_id(value):
    id = value
    return value
static var MAIN_INDEX = 0
static func jget_MAIN_INDEX():
    return MAIN_INDEX
static func jset_MAIN_INDEX(value):
    MAIN_INDEX = value
    return value
static var SECONDARY_INDEX = 1
static func jget_SECONDARY_INDEX():
    return SECONDARY_INDEX
static func jset_SECONDARY_INDEX(value):
    SECONDARY_INDEX = value
    return value

func jfields_RTSLayer():
    self.showMoreCaptionStates = self.debug
    self.inputProcessorArray = J.jnewarray(InputFactory.getInstance_0().MAX, null)
    self.rtsLayer2LogHelper = RTSLayer2LogHelper.getInstance_0()
    self.waypointLogHelperP = WaypointLogHelper.getInstance_0()
    self.waypoint2LogHelperP = Waypoint2LogHelper.getInstance_0()
    self.waypointRunnableLogHelperP = WaypointRunnableLogHelper.getInstance_0()
    self.buildFrameTimeHelper_pRTSLayer = TimeDelayHelper.new().jinit_TimeDelayHelper_1(50)
    self.fireTimeHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(700)
    self.hashtable = StdUtil.getInstance_0().createHashtable_0()
    self.healthInterface_pRTSLayer = Health.jget_NULL_HEALTH()
    self.hackVerticleBuild_pRTSLayer = self.BUILD_VALUE_pRTSLayer
    self.rtsLayerUtil_pRTSLayer = RTSLayerUtil.getInstance_0()
    self.layerDistanceUtil_pRTSLayer = LayerDistanceUtil.getInstance_0()
    return self

static func createSimulatedInstance_1(remoteInfo):
    var nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return RTSLayer.new().jinit_RTSLayer_16(RemoteInfo.jget_REMOTE_INFO(), GroupFactory.getInstance_0().NULL_GROUP_ARRAY, StringUtil.getInstance_0().EMPTY_STRING, StringUtil.getInstance_0().EMPTY_STRING, Health.jget_NULL_HEALTH(), NullRTSFormInputFactory.getInstance_0(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance_0(), RectangleFactory.jget_SINGLETON(), 0, 0, TileLayerPositionIntoViewPosition.new().jinit_TileLayerPositionIntoViewPosition_0())

func jinit_RTSLayer_16(remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition):
    super.jinit_MultiPlayerGameLayer_5(remoteInfo, groupInterface, name, rectangle, viewPosition)
    self.jfields_RTSLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initInputProcessors_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rootName_pRTSLayer = rootName
    self.healthInterface_pRTSLayer = healthInterface
    self.rtsFormInput_pRTSLayer = rtsFormInput
    setPosition_3(x, y, self.z)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.verticleBuildAnimationInterface_pRTSLayer = verticleBuildAnimationInterfaceFactoryInterface.getInstance_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.buildAnimationInterface_pRTSLayer = buildAnimationInterfaceFactoryInterface.getInstance_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.baseAnimationInterface = baseAnimationInterfaceFactoryInterface.getInstance_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.emptyAnimationInterface = emptyAnimationInterfaceFactoryInterface.getInstance_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.indexedButShouldBeRotationAnimationInterface = animationInterfaceFactoryInterface.getInstance_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.initAnimationInterface = self.indexedButShouldBeRotationAnimationInterface
    self.destroyAnimationInterface = proceduralAnimationInterfaceFactoryInterface.getInstanceAnimation_1(self.indexedButShouldBeRotationAnimationInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var animation = NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rangeAnimation = animation
    self.initRangeAnimation = animation
    self.sensorRangeAnimation = animation
    self.initSensorRangeAnimation = animation
    self.animationInterface_pRTSLayer = self.initAnimationInterface
    self.geographicMapCellPositionAreaBase = GeographicMapCellPositionArea.new().jinit_GeographicMapCellPositionArea_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    super.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var viewPosition2 = getViewPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    viewPosition2.setTiledLayer_1(tiledLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateWaypointBehavior_1(geographicMapInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateWaypointBehavior_1(geographicMapInterface):
    self.geographicMapCellPositionAreaBase.update_1(geographicMapInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func construct_1(rtsPlayerLayerInterface):
    ViewPositionEventHandler.getInstance_0().addListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.animationInterface_pRTSLayer = self.buildAnimationInterface_pRTSLayer
    self.hackVerticleBuild_pRTSLayer = 0

func select_0():
    self.rangeAnimation = self.initRangeAnimation
    self.sensorRangeAnimation = self.initSensorRangeAnimation
    setSelected_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return

func deselect_0():
    var animation = NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rangeAnimation = animation
    self.sensorRangeAnimation = animation
    setSelected_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setSelected_1(selected):
    self.selected_pRTSLayer = selected

func isSelected_0():
    return self.selected_pRTSLayer

func getPercentComplete_0():
    return self.percentCompleteP

func getScrollSelectionForm_0():
    return ScrollSelectionForm.getNullScrollSelectionForm_0()

func initInputProcessors_0():
    GameInputProcessorUtil.init_1(self.inputProcessorArray)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processBuiltTick_1(allBinaryLayerManager):
    self.animationInterface_pRTSLayer = self.indexedButShouldBeRotationAnimationInterface

func processTick_1(allBinaryLayerManager):
    while true:
        if isCompleted_0():
            processBuiltTick_1(allBinaryLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            build_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "processTick", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processInput_1(layerManager):
    pass

func reload_0():
    pass

func onMovement_1(trackingEvent):
    pass

func onMovementFound_1(trackingEvent):
    pass

func paint_1(graphics):
    super.paintFirst_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var viewPosition = getViewPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var viewX = viewPosition.getX_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var viewY = viewPosition.getY_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getAnimationInterface_0().paintXY_3(graphics, viewX, viewY)
    if JThrowable.any_pending and JThrowable.pending != null: return

func damage_2(damage, damageType):
    pass

func getSourceId_0():
    return RTSLayer.id

func downgrade_0():
    self.rtsLayerUtil_pRTSLayer.downgrade_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func upgrade_0():
    self.rtsLayerUtil_pRTSLayer.upgrade_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isCompleted_0():
    if (self.hackVerticleBuild_pRTSLayer < self.BUILD_VALUE_pRTSLayer):
        return false
    else:
        return true

func build_0():
    if self.buildFrameTimeHelper_pRTSLayer.isTimeTNT_0():
        self.animationInterface_pRTSLayer = self.buildAnimationInterface_pRTSLayer
        self.verticleBuildAnimationInterface_pRTSLayer.nextFrame_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.hackVerticleBuild_pRTSLayer = J.jint(self.hackVerticleBuild_pRTSLayer + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.percentCompleteP = J.jdiv((((int(100 * self.hackVerticleBuild_pRTSLayer) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.BUILD_VALUE_pRTSLayer)
    getHudPaintable_0().updateInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func isSelfUpgradeable_0():
    return true

func getCost_0():
    return self.rtsLayerUtil_pRTSLayer.getCost_1(self)

func getDowngradeCost_0():
    return self.rtsLayerUtil_pRTSLayer.getDowngradeCost_1(self)

func getUpgradeCost_0():
    return self.rtsLayerUtil_pRTSLayer.getUpgradeCost_1(self)

func isUpgradeable_0():
    if (getLevel_0() < getMaxLevel_0()):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isDowngradeable_0():
    if (getLevel_0() > 1):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func getLevel_0():
    return self.level_pRTSLayer

func setLevel_1(level):
    self.level_pRTSLayer = level

func getVerticleBuildAnimationInterface_0():
    return self.verticleBuildAnimationInterface_pRTSLayer

func getAnimationInterface_0():
    return self.animationInterface_pRTSLayer

func setAnimationInterface_1(animationInterface):
    self.animationInterface_pRTSLayer = animationInterface

func setTarget_1(targetGameLayer):
    var anotherTargetDistance = self.layerDistanceUtil_pRTSLayer.getDistance_2(self, targetGameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var waypointBehaviorBase = getWaypointBehavior_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    waypointBehaviorBase.setTargetWithDistance_2(targetGameLayer, anotherTargetDistance)
    if JThrowable.any_pending and JThrowable.pending != null: return

func createHudPaintable_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getHudPaintable_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getMaxLevel_0():
    return self.maxLevel_pRTSLayer

func setMaxLevel_1(maxLevel):
    self.maxLevel_pRTSLayer = maxLevel

func getHealthInterface_0():
    return self.healthInterface_pRTSLayer

func setHealthInterface_1(healthInterface):
    self.healthInterface_pRTSLayer = healthInterface

func getRTSFormInput_0():
    return self.rtsFormInput_pRTSLayer

func isDestroyed_0():
    return self.destroyed_pRTSLayer

func setDestroyed_1(destroyed):
    self.destroyed_pRTSLayer = destroyed
    if isDestroyed_0():
        DestroyedLayerProcessor.getInstance_0().add_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
        ViewPositionEventHandler.getInstance_0().removeListener_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getEndGeographicMapCellPositionList_0():
    return self.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0()

func getGeographicMapCellPositionArea_0():
    return self.geographicMapCellPositionAreaBase

func shouldHandleStartSameAsEnd_0():
    return true

func handleCost_1(ownerLayer):
    pass

func getWaypointBehavior_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getParentLayer_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getRTSLayer2LogHelper_0():
    return self.rtsLayer2LogHelper

func getWaypointLogHelper_0():
    return self.waypointLogHelperP

func getWaypoint2LogHelper_0():
    return self.waypoint2LogHelperP

func getWaypointRunnableLogHelper_0():
    return self.waypointRunnableLogHelperP

func shouldAddWaypointFromBuilding_0():
    return false

func getCaptionAnimationHelper_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func isShowMoreCaptionStates_0():
    return self.showMoreCaptionStates

func init_2(geographicMapCellHistory, geographicMapCellPositionBasicArrayList):
    pass

func getCurrentGeographicMapCellPosition_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getTopLeftGeographicMapCellPosition_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func getMoveOutOfBuildAreaPath_1(geographicMapCellPosition):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func setClosestGeographicMapCellHistory_1(pathsList):
    pass

func teleportTo_1(geographicMapCellPosition):
    pass

func setLoad_1(resource):
    pass

func getSurroundingGeographicMapCellPositionList_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func trackTo_1(reason):
    pass

func trackToDXY_2(dx, dy):
    pass

func isWaypointListEmptyOrOnlyTargets_0():
    return false

func getTrackingEvent_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return J.jnil()

func buildingChase_2(allbinaryLayer, cellPosition):
    return false

func allStop_0():
    pass

static func getMinStaticType_0():
    return 1

static func getMaxStaticType_0():
    return 4

static func isRTSLayer_1(layerInterface):
    if ((layerInterface.getType_0() >= RTSLayer.getMinStaticType_0()) and (layerInterface.getType_0() <= RTSLayer.getMaxStaticType_0())):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func implmentsTickableInterface_0():
    return true

func implmentsGameInputInterface_0():
    return true

func getRootName_0():
    return self.rootName_pRTSLayer

func getRotationAnimationInterface_0():
    return self.indexedButShouldBeRotationAnimationInterface

func setFrame_1(index):
    getRotationAnimationInterface_0().setFrame_1(index)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRotationAnimationInterface_1(rotationAnimationInterface):
    self.indexedButShouldBeRotationAnimationInterface = rotationAnimationInterface

