# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
class_name UnitWaypointBehavior2
extends UnitWaypointBehavior

const jinterfaces_UnitWaypointBehavior2 = " "
const jclassname_UnitWaypointBehavior2 = "org.allbinary.game.layer.unit.UnitWaypointBehavior2"
var logUtil = null
var unitWaypointStrings_pUnitWaypointBehavior2 = null
var basicColorFactory_pUnitWaypointBehavior2 = null
var layerDistanceUtil_pUnitWaypointBehavior2 = null
var pathFindingThreadPool_pUnitWaypointBehavior2 = null
var progressTimeDelayHelper_pUnitWaypointBehavior2 = null
var wanderPathsList_pUnitWaypointBehavior2 = null
var waypointPathRunnable_pUnitWaypointBehavior2 = null
var sensorRange_pUnitWaypointBehavior2 = 0
var closeRange_pUnitWaypointBehavior2 = 0
var nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 = null
var afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 = null
var waitingOnTargetPath_pUnitWaypointBehavior2 = false
var waitingOnWaypointPath_pUnitWaypointBehavior2 = false
var targetWithoutCachedPathLayerInterface_pUnitWaypointBehavior2 = null
var buildingSteeringVisitor_pUnitWaypointBehavior2 = null
static var runningWaypointPathList = null
static func jget_runningWaypointPathList():
    jclinit_UnitWaypointBehavior2()
    return runningWaypointPathList
static func jset_runningWaypointPathList(value):
    jclinit_UnitWaypointBehavior2()
    runningWaypointPathList = value
    return value
static var TARGET_DISTANCE = "Target Distance"
static func jget_TARGET_DISTANCE():
    jclinit_UnitWaypointBehavior2()
    return TARGET_DISTANCE
static func jset_TARGET_DISTANCE(value):
    jclinit_UnitWaypointBehavior2()
    TARGET_DISTANCE = value
    return value
static var TARGET_LAYER = "Target Layer"
static func jget_TARGET_LAYER():
    jclinit_UnitWaypointBehavior2()
    return TARGET_LAYER
static func jset_TARGET_LAYER(value):
    jclinit_UnitWaypointBehavior2()
    TARGET_LAYER = value
    return value

static var jclinitstate_UnitWaypointBehavior2 = false
static func jclinit_UnitWaypointBehavior2():
    if jclinitstate_UnitWaypointBehavior2:
        return
    jclinitstate_UnitWaypointBehavior2 = true
    runningWaypointPathList = BasicArrayListD.new().jinit_BasicArrayListD_0()

func jfields_UnitWaypointBehavior2():
    self.logUtil = LogUtil.getInstance_0()
    self.unitWaypointStrings_pUnitWaypointBehavior2 = UnitWaypointStrings.getInstance_0()
    self.basicColorFactory_pUnitWaypointBehavior2 = BasicColorFactory.getInstance_0()
    self.layerDistanceUtil_pUnitWaypointBehavior2 = LayerDistanceUtil.getInstance_0()
    self.pathFindingThreadPool_pUnitWaypointBehavior2 = PathFindingThreadPool.getInstance_0()
    self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.targetWithoutCachedPathLayerInterface_pUnitWaypointBehavior2 = CollidableDestroyableDamageableLayer.getNullInstance_0()
    self.buildingSteeringVisitor_pUnitWaypointBehavior2 = BuildingSteeringVisitor.jnew(self).jinit_BuildingSteeringVisitor_0()
    return self

func jinit_UnitWaypointBehavior2_2(ownerAdvancedRTSGameLayer, fakeWaypoint):
    jclinit_UnitWaypointBehavior2()
    super.jinit_UnitWaypointBehavior_2(ownerAdvancedRTSGameLayer, fakeWaypoint)
    self.jfields_UnitWaypointBehavior2()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.progressTimeDelayHelper_pUnitWaypointBehavior2 = TimeDelayHelper.new().jinit_TimeDelayHelper_1(5000)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.wanderPathsList_pUnitWaypointBehavior2 = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.waypointPathRunnable_pUnitWaypointBehavior2 = (MultipassWaypointPathRunnable.new().jinit_MultipassWaypointPathRunnable_0() if J2MEUtil.isHTML_0() else WaypointPathRunnable.new().jinit_WaypointPathRunnable_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initRange_1(weaponRange):
    super.initRange_1(weaponRange)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.closeRange_pUnitWaypointBehavior2 = weaponRange
    self.sensorRange_pUnitWaypointBehavior2 = (((int(weaponRange * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.initRange_3(self.associatedAdvancedRTSGameLayer, self.closeRange_pUnitWaypointBehavior2, self.sensorRange_pUnitWaypointBehavior2)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getNextUnvisitedPathGeographicMapCellPosition_0():
    return self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2

func isRunning_0():
    if self.waypointPathRunnable_pUnitWaypointBehavior2.isRunning_0():
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func processTick_1(allBinaryLayerManager):
    if self.waypointPathRunnable_pUnitWaypointBehavior2.isRunning_0():
        if not J.jsame(self.waypointPathsListP, UnitWaypointBehavior2.runningWaypointPathList):
            self.waypointPathRunnable_pUnitWaypointBehavior2.setRunning_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if self.waitingOnTargetPath_pUnitWaypointBehavior2:
                setTargetPath_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
            elif self.waitingOnWaypointPath_pUnitWaypointBehavior2:
                setWaypointPath_1(self.waypointPathRunnable_pUnitWaypointBehavior2.getTargetLayer_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1("Should not happen"))
                return
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    processTargetList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not self.waypointPathRunnable_pUnitWaypointBehavior2.isRunning_0()):
        processWaypoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not self.waypointPathRunnable_pUnitWaypointBehavior2.isRunning_0()):
        processTargeting_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not self.waypointPathRunnable_pUnitWaypointBehavior2.isRunning_0()):
        teleportIfNoProgress_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onEnemyMovement_1(layerInterface):
    var anotherTargetDistance = self.layerDistanceUtil_pUnitWaypointBehavior2.getDistance_2(self.associatedAdvancedRTSGameLayer, layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(layerInterface, self.currentTargetLayerInterfaceP):
        setCurrentTargetDistance_1(anotherTargetDistance)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        processPossibleTarget_2(layerInterface, anotherTargetDistance)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processPossibleTarget_2(layerInterface, anotherTargetDistance):
    var isShorterThanCurrentTargetDistance = (getCurrentTargetDistance_0() > anotherTargetDistance)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var isCurrentTargetDestroyed = (not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()) and self.currentTargetLayerInterfaceP.isDestroyed_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTarget_6(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((isWaypointListEmptyOrOnlyTargets_0() and isInSensorRange_2(layerInterface, anotherTargetDistance)) and ((isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed))):
        self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processSetTarget_4(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setTarget_2(layerInterface, anotherTargetDistance)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (isCloseRange_2(layerInterface, anotherTargetDistance) and ((isShorterThanCurrentTargetDistance or isCurrentTargetDestroyed))):
        self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTargetCloser_4(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setTarget_2(layerInterface, anotherTargetDistance)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func teleportIfNoProgress_0():
    if (isTrackingWaypoint_0() or self.associatedAdvancedRTSGameLayer.getParentLayer_0().isDestroyed_0()):
        if (self.progressTimeDelayHelper_pUnitWaypointBehavior2.isTimeTNT_0() and not J.jsame(self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())):
            self.associatedAdvancedRTSGameLayer.teleportTo_1(self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        if getCompleteTimeDelayHelper_0().isTimeTNT_0():
            var geographicMapCellPosition = self.currentGeographicMapCellHistoryP.getTracked_0().get_1((self.currentGeographicMapCellHistoryP.getSize_0() - 1))
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.associatedAdvancedRTSGameLayer.teleportTo_1(geographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTarget_2(layerInterface, anotherTargetDistance):
    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTarget_4(self.associatedAdvancedRTSGameLayer, self, layerInterface, anotherTargetDistance)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pUnitWaypointBehavior2.TARGET, BasicColorFactory.getInstance_0().GREEN)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.setLoad_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setCurrentTargetDistance_1(anotherTargetDistance)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setCurrentTargetLayerInterface_1(layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setTrackingWaypoint_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.targetList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((not isCloseRange_2(layerInterface, anotherTargetDistance)) and canInsertWaypoint_2(0, self.currentTargetLayerInterfaceP)):
        var geographicMapCellPosition = self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var pathFindingLayerInterface = (self.currentTargetLayerInterfaceP)
        var waypoint = pathFindingLayerInterface.getWaypointBehavior_0().getWaypoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var list = waypoint.getPathsListFromCacheOnly_1(geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setWaypointPathsList_1(list)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (self.waypointPathsListP == null):
            self.targetWithoutCachedPathLayerInterface_pUnitWaypointBehavior2 = self.currentTargetLayerInterfaceP
        elif (self.waypointPathsListP.size_0() != 0):
            setTargetPath_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTargetPath_0():
    if not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()):
        if self.currentTargetLayerInterfaceP.isDestroyed_0():
            self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPath_1(self.associatedAdvancedRTSGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pUnitWaypointBehavior2.KILL, self.basicColorFactory_pUnitWaypointBehavior2.ORANGE)
            if JThrowable.any_pending and JThrowable.pending != null: return
            clearTarget_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
        if J.jsame(self.currentTargetLayerInterfaceP, self.waypointPathRunnable_pUnitWaypointBehavior2.getTargetLayer_0()):
            self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPathIgnoreNewPath_2(self.associatedAdvancedRTSGameLayer, self)
            if JThrowable.any_pending and JThrowable.pending != null: return
            insertWaypoint_2(0, self.currentTargetLayerInterfaceP)
            if JThrowable.any_pending and JThrowable.pending != null: return
            setRandomGeographicMapCellHistory_1(self.waypointPathsListP)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setGeographicMapCellHistoryPath_1(geographicMapCellPositionBasicArrayList):
    setCurrentPathGeographicMapCellPosition_1(SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    super.setGeographicMapCellHistoryPath_1(geographicMapCellPositionBasicArrayList)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processWaypoint_0():
    var size = self.targetList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (size > 0):
        var targetLayer = self.targetList.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypoint_4(self.associatedAdvancedRTSGameLayer, self, targetLayer, size)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if targetLayer.isDestroyed_0():
            self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pUnitWaypointBehavior2.WAYPOINT_DESTROYED_SHORT, self.basicColorFactory_pUnitWaypointBehavior2.YELLOW)
            if JThrowable.any_pending and JThrowable.pending != null: return
            removeWaypoint_2(targetLayer, self.unitWaypointStrings_pUnitWaypointBehavior2.WAYPOINT_DESTROYED)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            var geographicMapCellPosition = self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if isTrackingWaypoint_0():
                self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTracked_2(self.associatedAdvancedRTSGameLayer, self)
                if JThrowable.any_pending and JThrowable.pending != null: return
                if visitIfAtMidPoint_1(geographicMapCellPosition):
                    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTrackedVisit_2(self.associatedAdvancedRTSGameLayer, geographicMapCellPosition)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (self.currentGeographicMapCellHistoryP.isAllVisited2_0() and not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0())):
                    var oldWaypointLayer = self.currentTargetLayerInterfaceP
                    oldWaypointLayer.getWaypointBehavior_0().getWaypoint_0().visit_1(self.associatedAdvancedRTSGameLayer)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pUnitWaypointBehavior2.ALL_VISITED_SHORT, self.basicColorFactory_pUnitWaypointBehavior2.GREEN)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    removeWaypoint_2(self.currentTargetLayerInterfaceP, self.unitWaypointStrings_pUnitWaypointBehavior2.ALL_VISITED)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            elif ((self.currentTargetLayerInterfaceP == null) or self.waypointOverridesAttacking):
                var list = targetLayer.getWaypointBehavior_0().getWaypoint_0().getPathsListFromCacheOnly_1(geographicMapCellPosition)
                if JThrowable.any_pending and JThrowable.pending != null: return
                setWaypointPathsList_1(list)
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (self.waypointPathsListP == null):
                    self.waitingOnWaypointPath_pUnitWaypointBehavior2 = true
                    self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pUnitWaypointBehavior2.THINKING, self.basicColorFactory_pUnitWaypointBehavior2.GREEN)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    runWaypointPathTask_1(targetLayer)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    return
                if JThrowable.any_pending and JThrowable.pending != null: return
                setWaypointPath_1(targetLayer)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func wander_0():
    if self.currentGeographicMapCellHistoryP.isAllVisited2_0():
        self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.wander_1(self.associatedAdvancedRTSGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pUnitWaypointBehavior2.WANDERING, self.basicColorFactory_pUnitWaypointBehavior2.RED)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.wanderPathsList_pUnitWaypointBehavior2.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.wanderPathsList_pUnitWaypointBehavior2.add_1(self.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        setRandomGeographicMapCellHistory_1(self.wanderPathsList_pUnitWaypointBehavior2)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    visitIfAtMidPoint_1(getCurrentPathGeographicMapCellPosition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateCurrentPathGeographicMapCellPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.trackTo_1(self.unitWaypointStrings_pUnitWaypointBehavior2.NEXT_PATH_NODE)
    if JThrowable.any_pending and JThrowable.pending != null: return

func visitIfAtMidPoint_1(geographicMapCellPosition):
    var unitLayer = self.associatedAdvancedRTSGameLayer
    if (not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()) and J.jsame(self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2, geographicMapCellPosition)):
        var point = geographicMapCellPosition.getMidPoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var afterNextPoint = self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2.getMidPoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var beyondMidPoint = true
        if (geographicMapCellPosition.getColumn_0() == self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2.getColumn_0()):
            pass
        elif (point.getX_0() < afterNextPoint.getX_0()):
            if ((((int(unitLayer.getXP_0() + unitLayer.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < point.getX_0()):
                beyondMidPoint = false
            if JThrowable.any_pending and JThrowable.pending != null: return false
        else:
            if ((((int(unitLayer.getXP_0() + unitLayer.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > point.getX_0()):
                beyondMidPoint = false
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (geographicMapCellPosition.getRow_0() == self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2.getRow_0()):
            pass
        elif (point.getY_0() < afterNextPoint.getY_0()):
            if ((((int(unitLayer.getYP_0() + unitLayer.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < point.getY_0()):
                beyondMidPoint = false
            if JThrowable.any_pending and JThrowable.pending != null: return false
        else:
            if ((((int(unitLayer.getYP_0() + unitLayer.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > point.getY_0()):
                beyondMidPoint = false
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if beyondMidPoint:
            return self.currentGeographicMapCellHistoryP.visit_1(geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func processTargetList_0():
    self.targetWithoutCachedPathLayerInterface_pUnitWaypointBehavior2 = CollidableDestroyableDamageableLayer.getNullInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = (((int(getPossibleTargetList_0().size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var layerInterface = getPossibleTargetList_0().get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if layerInterface.isDestroyed_0():
                getPossibleTargetList_0().remove_1(layerInterface)
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                onEnemyMovement_1(layerInterface)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(self.targetWithoutCachedPathLayerInterface_pUnitWaypointBehavior2, CollidableDestroyableDamageableLayer.getNullInstance_0()):
        self.waitingOnTargetPath_pUnitWaypointBehavior2 = true
        self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pUnitWaypointBehavior2.THINKING_ABOUT_TARGET, self.basicColorFactory_pUnitWaypointBehavior2.GREEN)
        if JThrowable.any_pending and JThrowable.pending != null: return
        runWaypointPathTask_1(self.currentTargetLayerInterfaceP)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    getPossibleTargetList_0().clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func processTargeting_0():
    if (not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()) and ((isInSensorRange_2(self.currentTargetLayerInterfaceP, getCurrentTargetDistance_0()) or isTrackingWaypoint_0()))):
        if self.currentTargetLayerInterfaceP.isDestroyed_0():
            self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.targetDestroyed_1(self.associatedAdvancedRTSGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pUnitWaypointBehavior2.KILL, self.basicColorFactory_pUnitWaypointBehavior2.ORANGE)
            if JThrowable.any_pending and JThrowable.pending != null: return
            clearTarget_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var dx = 0
        var dy = 0
        if isTrackingWaypoint_0():
            updateCurrentPathGeographicMapCellPosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var point = self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2.getMidPoint_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            dx = (((int((((int(self.associatedAdvancedRTSGameLayer.getXP_0() + self.associatedAdvancedRTSGameLayer.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - point.getX_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
            dy = (((int((((int(self.associatedAdvancedRTSGameLayer.getYP_0() + self.associatedAdvancedRTSGameLayer.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - point.getY_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargeting_3(self.associatedAdvancedRTSGameLayer, dx, dy)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargetingNonWayPoint_3(self.associatedAdvancedRTSGameLayer, dx, dy)
            if JThrowable.any_pending and JThrowable.pending != null: return
            dx = (((int(((((int(self.associatedAdvancedRTSGameLayer.getXP_0() + self.associatedAdvancedRTSGameLayer.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - ((((int(self.currentTargetLayerInterfaceP.getXP_0() + self.currentTargetLayerInterfaceP.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
            dy = (((int(((((int(self.associatedAdvancedRTSGameLayer.getYP_0() + self.associatedAdvancedRTSGameLayer.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) - ((((int(self.currentTargetLayerInterfaceP.getYP_0() + self.currentTargetLayerInterfaceP.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.associatedAdvancedRTSGameLayer.trackToDXY_2(dx, dy)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        if self.associatedAdvancedRTSGameLayer.getParentLayer_0().isDestroyed_0():
            wander_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            if self.associatedAdvancedRTSGameLayer.showMoreCaptionStates:
                self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pUnitWaypointBehavior2.STOP, self.basicColorFactory_pUnitWaypointBehavior2.YELLOW)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.associatedAdvancedRTSGameLayer.allStop_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateCurrentPathGeographicMapCellPosition_0():
    setLastPathGeographicMapCellPosition_1(getCurrentPathGeographicMapCellPosition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setCurrentPathGeographicMapCellPosition_1(self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 = self.currentGeographicMapCellHistoryP.getFirstUnvisited_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.afterNextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2 = self.currentGeographicMapCellHistoryP.getAfterIfNotLast_1(self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(getCurrentPathGeographicMapCellPosition_0(), self.nextUnvisitedPathGeographicMapCellPosition_pUnitWaypointBehavior2):
        self.progressTimeDelayHelper_pUnitWaypointBehavior2.setStartTimeTNT_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setWaypointPath_1(waypointLayer):
    if (self.waypointPathsListP.size_0() != 0):
        setCurrentTargetLayerInterface_1(waypointLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var MAX = Integer.MAX_VALUE
        setCurrentTargetDistance_1(MAX)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setRandomGeographicMapCellHistory_1(self.waypointPathsListP)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        waypointLayer.getWaypointBehavior_0().getWaypoint_0().visit_1(self.associatedAdvancedRTSGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings_pUnitWaypointBehavior2.ALREADY_THERE_SHORT, self.basicColorFactory_pUnitWaypointBehavior2.YELLOW)
        if JThrowable.any_pending and JThrowable.pending != null: return
        removeWaypoint_2(waypointLayer, self.unitWaypointStrings_pUnitWaypointBehavior2.ALREADY_THERE)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func runWaypointPathTask_1(waypointLayer):
    setWaypointPathsList_1(UnitWaypointBehavior2.runningWaypointPathList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.waypointPathRunnable_pUnitWaypointBehavior2.isRunning_0():
        JThrowable.jraise(Exception.new().jinit_Exception_1("Should never be running here"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.waypointPathRunnable_pUnitWaypointBehavior2.setRunning_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.waypointPathRunnable_pUnitWaypointBehavior2.setUnitLayer_1(self.associatedAdvancedRTSGameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.waypointPathRunnable_pUnitWaypointBehavior2.setTargetLayer_1(waypointLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.pathFindingThreadPool_pUnitWaypointBehavior2.runTask_1(self.waypointPathRunnable_pUnitWaypointBehavior2)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeWaypoint_2(waypointLayer, reason):
    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypoint_4(self.associatedAdvancedRTSGameLayer, self, waypointLayer, reason)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.targetList.remove_1(waypointLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointList_3(self.associatedAdvancedRTSGameLayer, self, self.targetList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(self.currentTargetLayerInterfaceP, waypointLayer):
        self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointClear_1(self.associatedAdvancedRTSGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        clearTarget_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func clearTarget_0():
    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.clearTarget_1(self.associatedAdvancedRTSGameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setCurrentTargetLayerInterface_1(CollidableDestroyableDamageableLayer.getNullInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setTrackingWaypoint_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var MAX = Integer.MAX_VALUE
    setCurrentTargetDistance_1(MAX)
    if JThrowable.any_pending and JThrowable.pending != null: return
    TrackingEventHandler.getInstance_0().fireEvent_1(self.associatedAdvancedRTSGameLayer.getTrackingEvent_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func isWaypointListEmptyOrOnlyTargets_0():
    var list = self.targetList
    if (list.size_0() == 0):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var layerInterface = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if layerInterface.isWaypointListEmptyOrOnlyTargets_0():
                return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func isCloseRange_2(layerInterface, targetDistance):
    return (targetDistance < (((int(self.closeRange_pUnitWaypointBehavior2 + layerInterface.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func isInSensorRange_2(layerInterface, targetDistance):
    return (targetDistance < (((int(self.sensorRange_pUnitWaypointBehavior2 + layerInterface.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func getCurrentTargetingStateString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()):
        stringBuffer.append_1(UnitWaypointBehavior2.TARGET_LAYER)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(self.commonSeps.SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(self.currentTargetLayerInterfaceP.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(" with ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(UnitWaypointBehavior2.TARGET_DISTANCE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(self.commonSeps.SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.appendint_1(getCurrentTargetDistance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func addWaypointFromUser_1(advancedRTSGameLayer):
    if advancedRTSGameLayer.isDestroyed_0():
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Trying to add a dead: ") + J.jstr(advancedRTSGameLayer))))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.addWaypointFromUser_2(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.targetList.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.targetList.add_1(advancedRTSGameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    clearTarget_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func addBuildingChase_2(allbinaryLayer, cellPosition):
    if (not self.buildingSteeringVisitor_pUnitWaypointBehavior2.getList_0().contains_1(allbinaryLayer)):
        self.buildingSteeringVisitor_pUnitWaypointBehavior2.getList_0().add_1(allbinaryLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.buildingSteeringVisitor_pUnitWaypointBehavior2.getPositionList_0().add_1(cellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not getSteeringVisitorList_0().contains_1(self.buildingSteeringVisitor_pUnitWaypointBehavior2)):
        getSteeringVisitorList_0().add_1(self.buildingSteeringVisitor_pUnitWaypointBehavior2)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func buildingChase_2(allbinaryLayer, cellPosition):
    return self.associatedAdvancedRTSGameLayer.buildingChase_2(allbinaryLayer, cellPosition)
class BuildingSteeringVisitor extends SteeringVisitor:
    const jinterfaces_BuildingSteeringVisitor = " "
    const jclassname_BuildingSteeringVisitor = "org.allbinary.game.layer.unit.BuildingSteeringVisitor"
    var jouter = null
    static func jnew(o):
        var r = BuildingSteeringVisitor.new()
        r.jouter = o
        return r
    var positionList_pBuildingSteeringVisitor = null
    
    func jfields_BuildingSteeringVisitor():
        self.positionList_pBuildingSteeringVisitor = BasicArrayListD.new().jinit_BasicArrayListD_0()
        return self
    
    func jinit_BuildingSteeringVisitor_0():
        super.jinit_SteeringVisitor_0()
        self.jfields_BuildingSteeringVisitor()
        return self
    
    func visit_1(anyType):
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        while true:
            if (getList_0().size_0() > 0):
                var allbinaryLayer = getList_0().get_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var cellPosition = getPositionList_0().get_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var clear = self.jouter.buildingChase_2(allbinaryLayer, cellPosition)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if clear:
                    getList_0().clear_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    self.positionList_pBuildingSteeringVisitor.clear_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var jreturnN117061 = NullUtil.getInstance_0().NULL_OBJECT
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return jreturnN117061
                if JThrowable.any_pending and JThrowable.pending != null: break
                var jreturnN117092 = BooleanFactory.getInstance_0().FALSE
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN117092
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN117123 = NullUtil.getInstance_0().NULL_OBJECT
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN117123
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            logUtil.put_4(commonStrings.EXCEPTION, self, "visit", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            return NullUtil.getInstance_0().NULL_OBJECT
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    
    func getPositionList_0():
        return self.positionList_pBuildingSteeringVisitor

