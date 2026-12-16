# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
class_name UnitLayer
extends AdvancedRTSGameLayer

const jinterfaces_UnitLayer = " BuildingEventListenerInterface TrackingEventListenerInterface "
const jclassname_UnitLayer = "org.allbinary.game.layer.unit.UnitLayer"
var basicColorFactory_pUnitLayer = null
var groupCommonFactory_pUnitLayer = null
var layerPartialCellPositionsUtil_pUnitLayer = null
var layerDistanceUtil_pUnitLayer = null
var angleFactory_pUnitLayer = null
var cellPositionFactory_pUnitLayer = null
var maxResourceLoad_pUnitLayer = 0
var vehicleProperties_pUnitLayer = null
var accelerationBasicDecimal = null
var decelerationBasicDecimal = null
var trackingEvent_pUnitLayer = null
var damageFloaters_pUnitLayer = null
var damageFloatersPaintableInterface_pUnitLayer = null
var healthBar_pUnitLayer = null
var moveSoundInterface_pUnitLayer = null
var initResourceAnimation_pUnitLayer = null
var resourceAnimation_pUnitLayer = null
var initPathAnimation_pUnitLayer = null
var pathAnimation_pUnitLayer = null
var captionAnimationHelper_pUnitLayer = null
var decalAnimation_pUnitLayer = null
var waypointLayerInterfaceFactoryInterface_pUnitLayer = null
var resourceLoad_pUnitLayer = 0
var weaponRange_pUnitLayer = 0
var rtsLogHelper = null
var rotationAnimationInterfaceP = null
var movementAngle_pUnitLayer = null
var steeringInsideGeographicMapCellPosition_pUnitLayer = null
var sensorGeographicMapCellPositionList_pUnitLayer = null
var CAPITAL_EVENT_pUnitLayer = null
static var partialPositionList = null
static func jget_partialPositionList():
    jclinit_UnitLayer()
    return partialPositionList
static func jset_partialPositionList(value):
    jclinit_UnitLayer()
    partialPositionList = value
    return value
static var SENSOR_RANGE_MULTIPLIER = 6
static func jget_SENSOR_RANGE_MULTIPLIER():
    jclinit_UnitLayer()
    return SENSOR_RANGE_MULTIPLIER
static func jset_SENSOR_RANGE_MULTIPLIER(value):
    jclinit_UnitLayer()
    SENSOR_RANGE_MULTIPLIER = value
    return value
static var MOVE = "Moving"
static func jget_MOVE():
    jclinit_UnitLayer()
    return MOVE
static func jset_MOVE(value):
    jclinit_UnitLayer()
    MOVE = value
    return value

static var jclinitstate_UnitLayer = false
static func jclinit_UnitLayer():
    if jclinitstate_UnitLayer:
        return
    jclinitstate_UnitLayer = true
    partialPositionList = BasicArrayListS.new().jinit_BasicArrayListS_1(4)

func jfields_UnitLayer():
    self.basicColorFactory_pUnitLayer = BasicColorFactory.getInstance_0()
    self.groupCommonFactory_pUnitLayer = GroupCommonFactory.getInstance_0()
    self.layerPartialCellPositionsUtil_pUnitLayer = LayerPartialCellPositionsUtil.getInstance_0()
    self.layerDistanceUtil_pUnitLayer = LayerDistanceUtil.getInstance_0()
    self.angleFactory_pUnitLayer = AngleFactory.getInstance_0()
    self.cellPositionFactory_pUnitLayer = CellPositionFactory.getInstance_0()
    self.accelerationBasicDecimal = BasicDecimal.new().jinit_BasicDecimal_1(1600)
    self.decelerationBasicDecimal = BasicDecimal.new().jinit_BasicDecimal_1(J.jint(-1000))
    self.resourceAnimation_pUnitLayer = NullIndexedAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    self.pathAnimation_pUnitLayer = NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    self.captionAnimationHelper_pUnitLayer = CaptionAnimationHelper.new().jinit_CaptionAnimationHelper_5(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(LayerCaptionResources.getInstance_0().RESOURCE).getInstance_1(0), J.jint(-23), J.jint(-25), 6, 0)
    self.rtsLogHelper = RTSLayerLogHelper.getInstance_0()
    self.movementAngle_pUnitLayer = self.angleFactory_pUnitLayer.NOT_ANGLE
    self.steeringInsideGeographicMapCellPosition_pUnitLayer = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.sensorGeographicMapCellPositionList_pUnitLayer = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.CAPITAL_EVENT_pUnitLayer = CapitalEvent.new().jinit_CapitalEvent_1(self)
    return self

func jinit_UnitLayer_25(remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, vehicleProperties, healthInterface, maxResourceLoad, moveSoundInterface, waypointLayerInterfaceFactoryInterface, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, decalAnimationInterfaceFactoryInterface, resourceAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, direction, x, y, z, viewPosition):
    jclinit_UnitLayer()
    super.jinit_AdvancedRTSGameLayer_18(remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, WaypointRTSFormInput.new().jinit_WaypointRTSFormInput_2(groupInterface, true), animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
    self.jfields_UnitLayer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setCollidableInferface_1(CollidableUnitBehavior.new().jinit_CollidableUnitBehavior_1(true))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.waypointLayerInterfaceFactoryInterface_pUnitLayer = waypointLayerInterfaceFactoryInterface
    self.maxResourceLoad_pUnitLayer = J.d_shortValue_0(maxResourceLoad)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.moveSoundInterface_pUnitLayer = moveSoundInterface
    if Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().DAMAGE_FLOATERS):
        self.damageFloaters_pUnitLayer = PtsDamageFloaters.new().jinit_PtsDamageFloaters_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.damageFloatersPaintableInterface_pUnitLayer = self.damageFloaters_pUnitLayer
    else:
        self.damageFloatersPaintableInterface_pUnitLayer = NullPaintable.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.damageFloaters_pUnitLayer = DamageFloaters.new().jinit_DamageFloaters_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if Features.getInstance_0().isFeature_1(GameFeatureFactory.getInstance_0().HEALTH_BARS):
        self.healthBar_pUnitLayer = HealthBar.new().jinit_HealthBar_4(self, getHealthInterface_0(), HealthBarTwodAnimation.new().jinit_HealthBarTwodAnimation_2(self, BasicHudFactory.getInstance_0().BOTTOMLEFT), J.jint(-1))
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        self.healthBar_pUnitLayer = NullPaintable.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.decalAnimation_pUnitLayer = decalAnimationInterfaceFactoryInterface.getInstance_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.initResourceAnimation_pUnitLayer = resourceAnimationInterfaceFactoryInterface.getInstance_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.initResourceAnimation_pUnitLayer.setFrameByDirection_1(direction)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.decalAnimation_pUnitLayer.setFrameByDirection_1(direction)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rotationAnimationInterfaceP = self.indexedButShouldBeRotationAnimationInterface
    self.rotationAnimationInterfaceP.setFrameByDirection_1(direction)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setMaxLevel_1(12)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.vehicleProperties_pUnitLayer = vehicleProperties
    self.trackingEvent_pUnitLayer = TrackingEvent.new().jinit_TrackingEvent_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.initPathAnimation_pUnitLayer = PathAnimation.new().jinit_PathAnimation_2(self, LinePathRelativeAnimation.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    super.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.initPathAnimation_pUnitLayer.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateWaypointBehavior_1(geographicMapInterface):
    var hashtable = StdUtil.getInstance_0().createHashtable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    hashtable.put_2(self.groupCommonFactory_pUnitLayer.ID, getGroupInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    hashtable.put_2(Layer.jget_ID(), self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    hashtable.put_2(AllBinaryGameLayerManager.jget_ID(), self.allBinaryGameLayerManagerP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setWaypointBehavior_1(UnitWaypointBehavior2.new().jinit_UnitWaypointBehavior2_2(self, self.waypointLayerInterfaceFactoryInterface_pUnitLayer.getNextInstance_4(hashtable, self.x, self.y, self.z)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var waypoint = (MultipassNoCacheWaypoint.new().jinit_MultipassNoCacheWaypoint_2(self, AttackSound.getInstance_0()) if J2MEUtil.isHTML_0() else NoCacheWaypoint.new().jinit_NoCacheWaypoint_2(self, AttackSound.getInstance_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    getWaypointBehavior_0().setWaypoint_1(waypoint)
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.updateWaypointBehavior_1(geographicMapInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    initRangeHack_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func construct_1(rtsPlayerLayerInterface):
    super.construct_1(rtsPlayerLayerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    TrackingEventHandler.getInstance_0().addListenerInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    WaypointEventHandlerFactory.getInstance_1(getGroupInterface_0()[0]).addListenerInterface_1(getUnitWaypointBehavior_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    BuildingEventHandler.getInstance_0().addListenerInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getUnitWaypointBehavior_0().setCurrentPathGeographicMapCellPosition_1(getCurrentGeographicMapCellPosition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateSensorGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getUnitWaypointBehavior_0().setLastPathGeographicMapCellPosition_1(getUnitWaypointBehavior_0().getCurrentPathGeographicMapCellPosition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateSensorGeographicMapCellPositionList_0():
    if VisibleCellPositionsSingleton.getInstance_0().shouldProcess_0():
        var currentGeographicMapCellPosition = getCurrentGeographicMapCellPosition_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.sensorGeographicMapCellPositionList_pUnitLayer.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.sensorGeographicMapCellPositionList_pUnitLayer.add_1(currentGeographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var sensorRange = (((int(self.weaponRange_pUnitLayer * UnitLayer.SENSOR_RANGE_MULTIPLIER) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        if JThrowable.any_pending and JThrowable.pending != null: return
        var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var totalCells = J.jdiv((J.jdiv(sensorRange, tiledLayer.getCellHeight_0())), 2)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var column = currentGeographicMapCellPosition.getColumn_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var row = currentGeographicMapCellPosition.getRow_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var lastColumn = (((int(column + totalCells) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var lastRow = (((int(row + totalCells) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if (lastColumn > tiledLayer.getColumns_0()):
            lastColumn = tiledLayer.getColumns_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (lastRow > tiledLayer.getRows_0()):
            lastRow = tiledLayer.getRows_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var firstColumn = (((int(column - totalCells) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        var firstRow = (((int(row - totalCells) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if (firstColumn < 0):
            firstColumn = 0
        if (firstRow < 0):
            firstRow = 0
        if true:
            var index = (((int(lastColumn - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while (index >= firstColumn):
                if true:
                    var index2 = (((int(lastRow - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    while (index2 >= firstRow):
                        var geographicMapCellPosition = geographicMapCellPositionFactory.getAt_2(index, index2)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        if (not self.sensorGeographicMapCellPositionList_pUnitLayer.contains_1(geographicMapCellPosition)):
                            self.sensorGeographicMapCellPositionList_pUnitLayer.add_1(geographicMapCellPosition)
                            if JThrowable.any_pending and JThrowable.pending != null: return
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        index2 = J.jint(index2 - 1)
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index - 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getSensorGeographicMapCellPositionList_0():
    return self.sensorGeographicMapCellPositionList_pUnitLayer

func select_0():
    self.pathAnimation_pUnitLayer = self.initPathAnimation_pUnitLayer
    super.select_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func deselect_0():
    self.pathAnimation_pUnitLayer = NullAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.deselect_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setSelected_1(selected):
    super.setSelected_1(selected)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if selected:
        if self.debug:
            self.rtsLogHelper = RTSLayerSelectedLogHelper.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.rtsLayer2LogHelper = RTSLayer2SelectedLogHelper.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        if self.debug:
            self.rtsLogHelper = RTSLayerLogHelper.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.rtsLayer2LogHelper = RTSLayer2LogHelper.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setClosestGeographicMapCellHistory_1(pathsList):
    self.rtsLogHelper.setClosestGeographicMapCellHistory_2(self, pathsList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var closestIndex = J.jint(-1)
    var shortestDistance = Integer.MAX_VALUE
    var currentDistance = Integer.MAX_VALUE
    if true:
        var index = (((int(pathsList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var geographicMapCellPositionBasicArrayList = pathsList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var geographicMapCellPosition = geographicMapCellPositionBasicArrayList.get_1((((int(geographicMapCellPositionBasicArrayList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: return
            currentDistance = self.layerDistanceUtil_pUnitLayer.getDistanceAt_2(self, geographicMapCellPosition.getMidPoint_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (currentDistance < shortestDistance):
                shortestDistance = currentDistance
                closestIndex = index
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (closestIndex >= 0):
        var geographicMapCellPositionBasicArrayList = pathsList.get_1(closestIndex)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var geographicMapCellPosition = geographicMapCellPositionBasicArrayList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        teleportTo_1(geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_2(geographicMapCellHistory, geographicMapCellPositionBasicArrayList):
    geographicMapCellHistory.trackAll_1(geographicMapCellPositionBasicArrayList)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onMovement_1(trackingEvent):
    while true:
        var layerInterface = trackingEvent.getLayerInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(layerInterface.getGroupInterface_0()[0], getGroupInterface_0()[0]):
            getUnitWaypointBehavior_0().getPossibleTargetList_0().add_1(layerInterface)
            if JThrowable.any_pending and JThrowable.pending != null: break
            layerInterface.onMovementFound_1(getTrackingEvent_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "onMovement", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onMovementFound_1(trackingEvent):
    var layerInterface = trackingEvent.getLayerInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(layerInterface.getGroupInterface_0()[0], getGroupInterface_0()[0]):
        getUnitWaypointBehavior_0().getPossibleTargetList_0().add_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func initRangeHack_0():
    var basicWeaponPart = getPartInterfaceArray_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    var weaponProperties = basicWeaponPart.getWeaponProperties_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.weaponRange_pUnitLayer = weaponProperties.getRange_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.initRangeAnimation = AdjustedCircleAnimation.createW_4(self.weaponRange_pUnitLayer, self.weaponRange_pUnitLayer, getWidth_0(), self.basicColorFactory_pUnitLayer.GREEN)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var sensorRange = (((int(self.weaponRange_pUnitLayer * UnitLayer.SENSOR_RANGE_MULTIPLIER) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.initSensorRangeAnimation = AdjustedCircleAnimation.createW_4(sensorRange, sensorRange, getWidth_0(), self.basicColorFactory_pUnitLayer.RED)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getUnitWaypointBehavior_0().initRange_1(self.weaponRange_pUnitLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fireTimeHelper.delay = (J.jd2i(weaponProperties.getReloadTime_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return

func processBuiltTick_1(allBinaryLayerManager):
    if (not getHealthInterface_0().isAlive_0()):
        if isReadyForExplosion_0():
            var currentFrame = self.destroyAnimationInterface.getFrame_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var size = (self.destroyAnimationInterface.getSize_0() - 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (currentFrame == size):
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
            setReadyForExplosion_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        super.processBuiltTick_1(allBinaryLayerManager)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captionAnimationHelper_pUnitLayer.tick_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getUnitWaypointBehavior_0().processTick_1(allBinaryLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return

func teleportTo_1(geographicMapCellPosition):
    var point = geographicMapCellPosition.getMidPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setPosition_3((((int(point.getX_0() - getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(point.getY_0() - getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), self.z)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getCurrentGeographicMapCellPosition_0():
    var geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY_2((self.x + getHalfWidth_0()), (self.y + getHalfHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var raceTrackGeographicMap = geographicMapInterface
    if (not raceTrackGeographicMap.isValid_1(geographicMapCellPosition)):
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Position is not really on the map: ") + J.jstr(geographicMapCellPosition))))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapCellPosition

func fire_2(layerManager, gameKeyEvent):
    if self.fireTimeHelper.isTimeTNT_0():
        fireAll_1(layerManager)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        reload_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func left_0():
    self.initResourceAnimation_pUnitLayer.previousRotation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.decalAnimation_pUnitLayer.previousRotation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rotationAnimationInterfaceP.previousRotation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func right_0():
    self.initResourceAnimation_pUnitLayer.nextRotation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.decalAnimation_pUnitLayer.nextRotation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rotationAnimationInterfaceP.nextRotation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func down_0():
    var velocityProperties = getVehicleProperties_0().getVelocityProperties_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not velocityProperties.isOverXYMaxForwardVelocity_0()):
        accelerate_1(self.decelerationBasicDecimal)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func up_0():
    var velocityProperties = getVehicleProperties_0().getVelocityProperties_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not velocityProperties.isOverXYMaxForwardVelocity_0()):
        accelerate_1(self.accelerationBasicDecimal)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func initInputProcessors_0():
    self.inputProcessorArray[Canvas.jget_RIGHT()] = SpecialRightGameInputProcessor.new().jinit_SpecialRightGameInputProcessor_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputProcessorArray[Canvas.jget_LEFT()] = SpecialLeftGameInputProcessor.new().jinit_SpecialLeftGameInputProcessor_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputProcessorArray[Canvas.jget_KEY_NUM0()] = SpecialFireGameInputProcessor.new().jinit_SpecialFireGameInputProcessor_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputProcessorArray[Canvas.jget_KEY_POUND()] = self.inputProcessorArray[Canvas.jget_KEY_NUM0()]
    self.inputProcessorArray[Canvas.jget_DOWN()] = SpecialDownGameInputProcessor.new().jinit_SpecialDownGameInputProcessor_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputProcessorArray[Canvas.jget_UP()] = SpecialUpGameInputProcessor.new().jinit_SpecialUpGameInputProcessor_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.initInputProcessors_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func processInput_1(layerManager):
    var list = getGameKeyEventList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var anyType = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var key = GameKeyEventUtil.getKey_1(anyType)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.inputProcessorArray[key].processEvent_2(layerManager, GameKeyEvent.jget_NONE())
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    list.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    groundFriction_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    move_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func accelerate_1(accelerate):
    getVehicleProperties_0().getVelocityProperties_0().addVelocityi_3(accelerate.getUnscaled_0(), J.jd2i(self.rotationAnimationInterfaceP.getAngleInfoP_0().getAngle_0()), 90)
    if JThrowable.any_pending and JThrowable.pending != null: return

func fireAll_1(layerManager):
    var angleInfo = self.rotationAnimationInterfaceP.getAngleInfoP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var angle = J.jd2i(((angleInfo.getAngle_0() + self.slightAngle)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.hashtable.put_2(SmallIntegerSingletonFactory.getInstance_0().getAt_1(1), SmallIntegerSingletonFactory.getInstance_0().getAt_1(J.jd2i(AngleFactory.getInstance_0().getAt_1(angle).getValue_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var salvoInterface = getPartInterfaceArray_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    salvoInterface.process_3(layerManager, J.jshort(angle), J.jshort(90))
    if JThrowable.any_pending and JThrowable.pending != null: return

func downgrade_0():
    if (getLevel_0() > 1):
        super.downgrade_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func upgrade_0():
    super.upgrade_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    initRangeHack_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func groundFriction_0():
    var vehicleFrictionProperties = getVehicleProperties_0().getVehicleFrictionProperties_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getVehicleProperties_0().getVehicleFrictionProperties_0().friction_2(getVehicleProperties_0().getVelocityProperties_0(), vehicleFrictionProperties.getTireFrictionNominator_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func trackTo_1(reason):
    var waypointBehaviorBase = self.waypointBehaviorBase
    var nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var point = nextUnvisitedPathGeographicMapCellPosition.getMidPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var dx = (((int(((((int(getXP_0() + getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - point.getX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var dy = (((int(((((int(getYP_0() + getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - point.getY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.rtsLogHelper.trackTo_5(self, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason)
    if JThrowable.any_pending and JThrowable.pending != null: return
    trackToDXY_2(dx, dy)
    if JThrowable.any_pending and JThrowable.pending != null: return

func trackToDXY_2(dx, dy):
    var angleOfTarget = 0
    trackToDXYTargetAngle_3(dx, dy, angleOfTarget)
    if JThrowable.any_pending and JThrowable.pending != null: return

func turnTo_3(dx, dy, targetAngle):
    var waypointBehaviorBase = self.waypointBehaviorBase
    var nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var evading = false
    if J.jsame(getUnitWaypointBehavior_0().getSensorAction_0(), SensorActionFactory.getInstance_0().EVADE):
        self.rtsLogHelper.evade_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        evading = true
        targetAngle = (((int(targetAngle + 180) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var angleInfo = self.rotationAnimationInterfaceP.getAngleInfoP_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var angle = FrameUtil.getInstance_0().adjustAngleToFrameAngle_1((((int(angleInfo.getAngle_0() - 270) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return false
    self.rtsLogHelper.turnTo_8(self, dx, dy, angleInfo, angle, self.movementAngle_pUnitLayer, evading, targetAngle)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var gameKeyEventFactory = GameKeyEventFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((dx == 0) and (dy == 0)):
        self.rtsLogHelper.doneMoving_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    elif ((J.jd2i(self.movementAngle_pUnitLayer.getValue_0())) == angle):
        if ((dx > 0) and J.jsame(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.LEFT)):
            self.rtsLogHelper.movingLeft_1(self)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if ((dx < 0) and J.jsame(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.RIGHT)):
            self.rtsLogHelper.movingRight_1(self)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if ((dy > 0) and J.jsame(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.UP)):
            self.rtsLogHelper.movingUp_1(self)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if ((dy < 0) and J.jsame(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.DOWN)):
            self.rtsLogHelper.movingDown_1(self)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.rtsLogHelper.currentMoveEnded_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (J.jsame(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.LEFT) or J.jsame(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.RIGHT)):
            handleDeltalY_2(dx, dy)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        elif (J.jsame(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.UP) or J.jsame(self.movementAngle_pUnitLayer, self.angleFactory_pUnitLayer.DOWN)):
            handleDeltalX_2(dx, dy)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    else:
        if not J.jsame(nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
            if not J.jsame(self.steeringInsideGeographicMapCellPosition_pUnitLayer, nextUnvisitedPathGeographicMapCellPosition):
                if ((Math.abs_1(dx) > Math.abs_1(dy)) and (dy != 0)):
                    handleDeltalY_2(dx, dy)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                elif (dx != 0):
                    handleDeltalX_2(dx, dy)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                else:
                    handleDeltalY_2(dx, dy)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                if JThrowable.any_pending and JThrowable.pending != null: return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var deltaAngle2 = (self.movementAngle_pUnitLayer.getValue_0() - angle)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (deltaAngle2 > 0):
                self.rtsLogHelper.rotateRight_1(self)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(self, Canvas.jget_RIGHT()))
                if JThrowable.any_pending and JThrowable.pending != null: return false
            else:
                self.rtsLogHelper.rotateLeft_1(self)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(self, Canvas.jget_LEFT()))
                if JThrowable.any_pending and JThrowable.pending != null: return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        else:
            self.rtsLogHelper.noRotation_1(self)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func handleDeltalX_2(dx, dy):
    var waypointBehaviorBase = self.waypointBehaviorBase
    var nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (dx > 0):
        self.movementAngle_pUnitLayer = self.angleFactory_pUnitLayer.LEFT
        self.steeringInsideGeographicMapCellPosition_pUnitLayer = nextUnvisitedPathGeographicMapCellPosition
    else:
        self.movementAngle_pUnitLayer = self.angleFactory_pUnitLayer.RIGHT
        self.steeringInsideGeographicMapCellPosition_pUnitLayer = nextUnvisitedPathGeographicMapCellPosition
    self.rtsLogHelper.handle_2(self, self.movementAngle_pUnitLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func handleDeltalY_2(dx, dy):
    var waypointBehaviorBase = self.waypointBehaviorBase
    var nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (dy > 0):
        self.movementAngle_pUnitLayer = self.angleFactory_pUnitLayer.UP
        self.steeringInsideGeographicMapCellPosition_pUnitLayer = nextUnvisitedPathGeographicMapCellPosition
    else:
        self.movementAngle_pUnitLayer = self.angleFactory_pUnitLayer.DOWN
        self.steeringInsideGeographicMapCellPosition_pUnitLayer = nextUnvisitedPathGeographicMapCellPosition
    self.rtsLogHelper.handle_2(self, self.movementAngle_pUnitLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func trackToDXYTargetAngle_3(dx, dy, targetAngle):
    var list = getUnitWaypointBehavior_0().getSteeringVisitorList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (list.size_0() > 0):
        if true:
            var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while (index >= 0):
                var steeringVisitor = list.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var anyType = steeringVisitor.visit_1(self)
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (anyType == null):
                    list.removeAt_1(index)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index - 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
        fireOrMove_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (not turnTo_3(dx, dy, targetAngle)):
        fireOrMove_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func fireOrMove_0():
    var gameKeyEventFactory = GameKeyEventFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if getUnitWaypointBehavior_0().needToMove_0():
        self.rtsLayer2LogHelper.steeringUp_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (self.showMoreCaptionStates and (not self.captionAnimationHelper_pUnitLayer.isShowing_0())):
            self.captionAnimationHelper_pUnitLayer.update_2(UnitLayer.MOVE, self.basicColorFactory_pUnitLayer.GREEN)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(self, Canvas.jget_UP()))
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.captionAnimationHelper_pUnitLayer.update_2(CommonPhoneStrings.getInstance_0().FIRE, self.basicColorFactory_pUnitLayer.RED)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.rtsLayer2LogHelper.steeringFireOrStop_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
        allStop_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        getGameKeyEventList_0().add_1(gameKeyEventFactory.getInstanceForKey_2(self, Canvas.jget_KEY_NUM0()))
        if JThrowable.any_pending and JThrowable.pending != null: return
        TrackingEventHandler.getInstance_0().fireEvent_1(getTrackingEvent_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func move_0():
    while true:
        var velocityProperties = getVehicleProperties_0().getVelocityProperties_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var velocityXScaled = J.jd2l(velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var velocityYScaled = J.jd2l(velocityProperties.getVelocityYBasicDecimalP_0().getScaled_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        getUnitWaypointBehavior_0().move_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if ((velocityXScaled != 0) or (velocityYScaled != 0)):
            getUnitWaypointBehavior_0().setMoving_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var geographicMapCompositeInterface = self.allBinaryGameLayerManagerP
            var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.layerPartialCellPositionsUtil_pUnitLayer.getAllDXY_5(geographicMapInterface, self, J.jd2i(velocityXScaled), J.jd2i(velocityYScaled), UnitLayer.getPartialpositionlist_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var cellPosition = DropCellPositionHistory.getInstance_0().getCellPositionWithDrop_1(UnitLayer.getPartialpositionlist_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if J.jsame(cellPosition, self.cellPositionFactory_pUnitLayer.NONE):
                var tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var tiledLayerUtil = TiledLayerUtil.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var x = (self.x + J.jd2i(velocityXScaled))
                var y = (self.y + J.jd2i(velocityYScaled))
                x = tiledLayerUtil.keepOnMapX_3(tiledLayer, x, getWidth_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                y = tiledLayerUtil.keepOnMapY_3(tiledLayer, y, getHeight_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                setPosition_3(x, y, self.z)
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                var allbinaryLayer = DropCellPositionHistory.getInstance_0().getLayerInterface_1(cellPosition)
                if JThrowable.any_pending and JThrowable.pending != null: break
                getUnitWaypointBehavior_0().setMovingFromStopped_1(false)
                if JThrowable.any_pending and JThrowable.pending != null: break
                getUnitWaypointBehavior_0().addBuildingChase_2(allbinaryLayer, cellPosition)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if getUnitWaypointBehavior_0().isMoving_0():
            TrackingEventHandler.getInstance_0().fireEvent_1(getTrackingEvent_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            getUnitWaypointBehavior_0().setMovingFromStopped_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (getUnitWaypointBehavior_0().isMovingFromStopped_0() and isVisible_0()):
            SecondaryPlayerQueueFactory.getInstance_0().add_1(self.moveSoundInterface_pUnitLayer)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "move", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func allStop_0():
    var velocityProperties = getVehicleProperties_0().getVelocityProperties_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    velocityProperties.getVelocityXBasicDecimalP_0().setint_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    if isVisible_0():
        super.paint_1(graphics)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var viewPosition = getViewPosition_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var viewX = viewPosition.getX_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var viewY = viewPosition.getY_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.decalAnimation_pUnitLayer.paintXY_3(graphics, viewX, viewY)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.rangeAnimation.paintXY_3(graphics, viewX, viewY)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.sensorRangeAnimation.paintXY_3(graphics, viewX, viewY)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.damageFloatersPaintableInterface_pUnitLayer.paint_1(graphics)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.healthBar_pUnitLayer.paint_1(graphics)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.captionAnimationHelper_pUnitLayer.paintXY_3(graphics, viewX, viewY)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.pathAnimation_pUnitLayer.paintXY_3(graphics, viewX, viewY)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.resourceAnimation_pUnitLayer.paintXY_3(graphics, viewX, viewY)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onBuildingEvent_1(event):
    var buildingLayer = event.getRtsLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getUnitWaypointBehavior_0().moveAwayFromBuilding_1(buildingLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getVehicleProperties_0():
    return self.vehicleProperties_pUnitLayer

func damage_2(damage, damageType):
    super.damage_2(damage, damageType)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.damageFloaters_pUnitLayer.add_1(damage)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (damage > 0):
        getHealthInterface_0().damage_1(damage)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getDamage_1(damageType):
    return 0

func setDestroyed_1(destroyed):
    self.logUtil.putF_3(self.commonStrings.START, self, "setDestroyed")
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.setDestroyed_1(destroyed)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if isDestroyed_0():
        WaypointEventHandlerFactory.getInstance_1(getGroupInterface_0()[0]).removeListener_1(getUnitWaypointBehavior_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        TrackingEventHandler.getInstance_0().removeListener_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
        BuildingEventHandler.getInstance_0().removeListener_1(self)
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

func getLoad_0():
    return self.resourceLoad_pUnitLayer

func clearResourceAnimation_0():
    self.resourceAnimation_pUnitLayer = NullIndexedAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setLoad_1(resource):
    if (resource > 0):
        self.resourceAnimation_pUnitLayer = self.initResourceAnimation_pUnitLayer
    else:
        clearResourceAnimation_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.resourceLoad_pUnitLayer = resource

func addLoad_1(resource):
    self.resourceLoad_pUnitLayer = (((int(self.resourceLoad_pUnitLayer + resource) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func handleCost_1(ownerLayer):
    if (getLoad_0() > 0):
        self.CAPITAL_EVENT_pUnitLayer.setValue_1(getLoad_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        CapitalEventHandlerFactory.getInstance_1(ownerLayer.getGroupInterface_0()[0]).fireEvent_1(self.CAPITAL_EVENT_pUnitLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setLoad_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func createHudPaintable_0():
    var rtsLayerHudPaintable = RTSLayerHudPaintable.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    rtsLayerHudPaintable.setBasicColorP_1(self.allBinaryGameLayerManagerP.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    rtsLayerHudPaintable.setRtsLayer_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return rtsLayerHudPaintable

func getHudPaintable_0():
    var rtsLayerHudPaintable = RTSLayerHudPaintable.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return rtsLayerHudPaintable

func getType_0():
    return 1

static func getStaticType_0():
    jclinit_UnitLayer()
    return 1

func getUnitWaypointBehavior_0():
    return getWaypointBehavior_0()

func getTrackingEvent_0():
    return self.trackingEvent_pUnitLayer

func getCaptionAnimationHelper_0():
    return self.captionAnimationHelper_pUnitLayer

func isSelfUpgradeable_0():
    return false

func getMaxResourceLoad_0():
    return self.maxResourceLoad_pUnitLayer

static func getPartialpositionlist_0():
    jclinit_UnitLayer()
    return UnitLayer.partialPositionList

