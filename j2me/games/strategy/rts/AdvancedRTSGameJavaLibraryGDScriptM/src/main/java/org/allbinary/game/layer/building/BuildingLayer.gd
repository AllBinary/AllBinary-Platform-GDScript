# Generated Code Do Not Modify
# package org.allbinary.game.layer.building
class_name BuildingLayer
extends AdvancedRTSGameLayer

const jinterfaces_BuildingLayer = " RotationAnimationInterfaceCompositeInterface TrackingEventListenerInterface "
const jclassname_BuildingLayer = "org.allbinary.game.layer.building.BuildingLayer"
var buildingLevelCost_pBuildingLayer = 0
var productivity_pBuildingLayer = 0
var efficiency_pBuildingLayer = 0
var efficiencyPerLevel_pBuildingLayer = 0
var trackingEvent_pBuildingLayer = null
var damageFloaters_pBuildingLayer = null
var damageFloatersPaintableInterface_pBuildingLayer = null
var healthBar_pBuildingLayer = null
var pathsHashtable_pBuildingLayer = null
var local = false
var timeDelayHelper = null

func jfields_BuildingLayer():
    self.timeDelayHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(3000)
    return self

static func createSimulated_0():
    var nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return BuildingLayer.new().jinit_BuildingLayer_17(RemoteInfo.jget_REMOTE_INFO(), SimulatedBuildingPropertiesFactory.getInstance_0(), AdvancedRTSProperties.createPropertiesSimulated_0(), GroupFactory.getInstance_0().NULL_GROUP_ARRAY, StringUtil.getInstance_0().EMPTY_STRING, StringUtil.getInstance_0().EMPTY_STRING, Health.jget_NULL_HEALTH(), NullRTSFormInputFactory.getInstance_0(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance_0(), RectangleFactory.jget_SINGLETON(), 0, 0)

func jinit_BuildingLayer_17(remoteInfo, buildingPropertiesFactory, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y):
    super.jinit_AdvancedRTSGameLayer_18(remoteInfo, NullPathFindingLayer.jget_NULL_PATH_FINDING_LAYER(), advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, TileLayerPositionIntoViewPosition.new().jinit_TileLayerPositionIntoViewPosition_0())
    self.jfields_BuildingLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setCollidableInferface_1(CollidableRTSBehavior.new().jinit_CollidableRTSBehavior_1(true))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getWaypointBehavior_0().setWaypoint_1(Waypoint.new().jinit_Waypoint_2(self, SelectSound.getInstance_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.damageFloaters_pBuildingLayer = buildingPropertiesFactory.getDamageFloaters_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.damageFloatersPaintableInterface_pBuildingLayer = buildingPropertiesFactory.damageFloatersPaintableInterface
    self.healthBar_pBuildingLayer = buildingPropertiesFactory.getHealthBar_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.pathsHashtable_pBuildingLayer = buildingPropertiesFactory.getHashtable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setMaxLevel_1(30)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setProductivity_1(1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setEfficiency_1(calculateEfficiency_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.efficiencyPerLevel_pBuildingLayer = buildingPropertiesFactory.getEfficiencyPerLevel_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.efficiency_pBuildingLayer = self.efficiencyPerLevel_pBuildingLayer
    generateMoveOutOfBuildAreaPaths_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.trackingEvent_pBuildingLayer = buildingPropertiesFactory.getTrackingEvent_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initVisibility_1(rtsPlayerLayerInterface):
    var advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface
    if advancedRTSPlayerLayerInterface.isLocalPlayer_0():
        self.local = true
        addVisibility_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.local = false
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.initVisibility_1(rtsPlayerLayerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func construct_1(rtsPlayerLayerInterface):
    super.construct_1(rtsPlayerLayerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    TrackingEventHandler.getInstance_0().addListenerInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onMovement_1(trackingEvent):
    while true:
        var layerInterface = trackingEvent.getLayerInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(layerInterface.getGroupInterface_0()[0], getGroupInterface_0()[0]):
            layerInterface.onMovementFound_1(self.trackingEvent_pBuildingLayer)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "onMovement", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processBuiltTick_1(allBinaryLayerManager):
    if getHealthInterface_0().isDamaged_0():
        setAnimationInterface_1(self.destroyAnimationInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not getHealthInterface_0().isAlive_0()):
        if isReadyForExplosion_0():
            var currentFrame = self.destroyAnimationInterface.getFrame_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var size = (self.destroyAnimationInterface.getSize_0() - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if ((currentFrame == size) and (not self.timeDelayHelper.isTimeTNT_0())):
                if (not getHealthInterface_0().isAlive_0()):
                    setDestroyed_1(true)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                self.destroyAnimationInterface.nextFrame_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            setAnimationInterface_1(self.destroyAnimationInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
            SecondaryPlayerQueueFactory.getInstance_0().add_1(ExplosionBasicSound.getInstance_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.shakeListener.onSmallShakeEvent_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.vibration.vibrate_3(self.duration, 0, 0)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.timeDelayHelper.setStartTimeTNT_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            setReadyForExplosion_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        super.processBuiltTick_1(allBinaryLayerManager)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.indexedButShouldBeRotationAnimationInterface.nextFrame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func calculateEfficiency_0():
    return self.efficiencyPerLevel_pBuildingLayer

func getCost_0():
    var total = RTSLayerUtil.getInstance_0().getCostExponential_1(J.jd2l(((((int(getLevel_0() * getBuildingLevelCost_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return J.jd2i(total)

func getDowngradeCost_0():
    var downgradeCost = RTSLayerUtil.getInstance_0().getCostExponential_1(J.jd2l(((((int(((((int(getLevel_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * getBuildingLevelCost_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    self.logUtil.putF_3((J.jstrs("Cost: ") + J.jstr(downgradeCost)), self, "getDowngradeCost")
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return J.jdiv((((int(J.jd2i(downgradeCost) * 9) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 10)

func getUpgradeCost_0():
    var upgradeCost = RTSLayerUtil.getInstance_0().getCostExponential_1(J.jd2l(((((int(((((int(getLevel_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * getBuildingLevelCost_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return J.jd2i(upgradeCost)

func downgrade_0():
    super.downgrade_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setProductivity_1((((int(getProductivity_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setEfficiency_1((((int(getEfficiency_0() - calculateEfficiency_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    getHealthInterface_0().setMaxHealth_1((((int(getHealthInterface_0().getMaxHealth_0() - ((((int(((((int(getLevel_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) * 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func upgrade_0():
    super.upgrade_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setProductivity_1((((int(getProductivity_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setEfficiency_1((((int(getEfficiency_0() + calculateEfficiency_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    getHealthInterface_0().setMaxHealth_1((((int(getHealthInterface_0().getMaxHealth_0() + ((((int(getLevel_0() * 100) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func getBuildingLevelCost_0():
    return self.buildingLevelCost_pBuildingLayer

func setBuildingLevelCost_1(buildingLevelCost):
    self.buildingLevelCost_pBuildingLayer = buildingLevelCost

func getProductivity_0():
    return self.productivity_pBuildingLayer

func setProductivity_1(productivity):
    self.productivity_pBuildingLayer = productivity

func getEfficiency_0():
    return self.efficiency_pBuildingLayer

func setEfficiency_1(efficiency):
    self.efficiency_pBuildingLayer = efficiency

func generateMoveOutOfBuildAreaPaths_0():
    var occupyList = self.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var surroundList = self.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var NO_DIRECTION = DirectionFactory.getInstance_0().NO_DIRECTION
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var pathsList = null
    var occupyGeographicMapCellPosition = null
    var surroundGeographicMapCellPosition = null
    var list = null
    if true:
        var index2 = (((int(occupyList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index2 >= 0):
            pathsList = BasicArrayListD.new().jinit_BasicArrayListD_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            occupyGeographicMapCellPosition = occupyList.get_1(index2)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if true:
                var index = (((int(surroundList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                while (index >= 0):
                    surroundGeographicMapCellPosition = surroundList.get_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    if not J.jsame(geographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition_2(surroundGeographicMapCellPosition, occupyGeographicMapCellPosition), NO_DIRECTION):
                        list = BasicArrayListS.new().jinit_BasicArrayListS_1(1)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        list.add_1(surroundGeographicMapCellPosition)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        pathsList.add_1(list)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    index = J.jint(index - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.pathsHashtable_pBuildingLayer.put_2(occupyGeographicMapCellPosition, pathsList)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index2 = J.jint(index2 - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getMoveOutOfBuildAreaPath_1(geographicMapCellPosition):
    var pathsList = self.pathsHashtable_pBuildingLayer.get_1(geographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return pathsList

func getEndGeographicMapCellPositionList_0():
    return self.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0()

func shouldHandleStartSameAsEnd_0():
    return false

func paint_1(graphics):
    if isVisible_0():
        super.paint_1(graphics)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.damageFloatersPaintableInterface_pBuildingLayer.paint_1(graphics)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.healthBar_pBuildingLayer.paint_1(graphics)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func damage_2(damage, damageType):
    super.damage_2(damage, damageType)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.damageFloaters_pBuildingLayer.add_1(damage)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (damage > 0):
        getHealthInterface_0().damage_1(damage)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getDamage_1(damageType):
    return 0

func addVisibility_0():
    var geographicMapCellPositionArea = self.geographicMapCellPositionAreaBase
    var occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    VisibleCellPositionsSingleton.getInstance_0().addStationaryCellPositions_1(occupyList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    VisibleCellPositionsSingleton.getInstance_0().addStationaryCellPositions_1(surroundList)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeVisibility_0():
    var occupyList = self.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    VisibleCellPositionsSingleton.getInstance_0().removeStationaryCellPositions_1(occupyList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var surroundList = self.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    VisibleCellPositionsSingleton.getInstance_0().removeStationaryCellPositions_1(surroundList)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setDestroyed_1(destroyed):
    super.setDestroyed_1(destroyed)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if isDestroyed_0():
        DropCellPositionHistory.getInstance_0().removeAll_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
        TrackingEventHandler.getInstance_0().removeListener_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if self.local:
            removeVisibility_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not getHealthInterface_0().isAlive_0()):
            var damage = getHealthInterface_0().getMaxHealth_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (damage > 10):
                SecondaryPlayerQueueFactory.getInstance_0().add_1(ExplosionBasicSound.getInstance_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (damage < 100):
                    self.shakeListener.onSmallShakeEvent_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    self.vibration.vibrate_3(self.duration, 0, 0)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                elif (damage < 1000):
                    self.shakeListener.onMediumShakeEvent_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    self.vibration.vibrate_3((self.duration * 2), 0, 0)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                elif (damage < 3000):
                    self.shakeListener.onLargeShakeEvent_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    self.vibration.vibrate_3((self.duration * 4), 0, 0)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func createHudPaintable_0():
    var buildingInfoHudPaintable = BuildingInfoHudPaintable.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    buildingInfoHudPaintable.setBasicColorP_1(self.allBinaryGameLayerManagerP.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    buildingInfoHudPaintable.setRtsLayer_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return buildingInfoHudPaintable

func getHudPaintable_0():
    var buildingInfoHudPaintable = BuildingInfoHudPaintable.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return buildingInfoHudPaintable

func getType_0():
    return BuildingLayer.getStaticType_0()

static func getStaticType_0():
    return 2

func getRotationAnimationInterface_0():
    return super.getRotationAnimationInterface_0()

func setFrame_1(index):
    super.setFrame_1(index)
    if JThrowable.any_pending and JThrowable.pending != null: return

