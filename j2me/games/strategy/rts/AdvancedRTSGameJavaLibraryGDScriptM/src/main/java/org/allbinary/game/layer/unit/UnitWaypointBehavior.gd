# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
class_name UnitWaypointBehavior
extends WaypointBehaviorBase

const jinterfaces_UnitWaypointBehavior = " WaypointEventListenerInterface "
const jclassname_UnitWaypointBehavior = "org.allbinary.game.layer.unit.UnitWaypointBehavior"
var commonSeps = null
var unitWaypointStrings = null
var longWeaponRange = 0
var sensorAction = null
var completeTimeDelayHelper = null
var currentGeographicMapCellHistoryP = null
var lastPathGeographicMapCellPosition = null
var currentPathGeographicMapCellPosition = null
var FAKE_WAYPOINT_LAYER = null
var targetList = null
var possibleTargetList = null
var associatedAdvancedRTSGameLayer = null
var moving = false
var movingFromStopped = false
var waypointPathsListP = null
var currentTargetDistance = 0
var currentTargetLayerInterfaceP = null
var trackingWaypoint = false
var repeatedToLong = null

func jfields_UnitWaypointBehavior():
    self.commonSeps = CommonSeps.getInstance_0()
    self.unitWaypointStrings = UnitWaypointStrings.getInstance_0()
    self.sensorAction = SensorActionFactory.getInstance_0().ATTACK
    self.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    self.currentPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    self.waypointPathsListP = BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    self.currentTargetDistance = Integer.MAX_VALUE
    self.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer.getNullInstance_0()
    self.repeatedToLong = TimeDelayHelper.new().jinit_TimeDelayHelper_1(22000)
    return self

func jinit_UnitWaypointBehavior_2(associatedAdvancedRTSGameLayer, fakeWaypoint):
    super.jinit_WaypointBehaviorBase_0()
    self.jfields_UnitWaypointBehavior()
    self.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer
    self.completeTimeDelayHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(30000)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.targetList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.possibleTargetList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setWaypointPathsList_1(BasicArrayListUtil.getInstance_0().getImmutableInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.currentGeographicMapCellHistoryP = GeographicMapCellHistory.new().jinit_GeographicMapCellHistory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.FAKE_WAYPOINT_LAYER = fakeWaypoint
    return self

func initRange_1(weaponRange):
    self.longWeaponRange = J.jdiv(weaponRange, 2)

func onEvent_1(eventObject):
    ForcedLogUtil.log_2(EventStrings.getInstance_0().PERFORMANCE_MESSAGE, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onWaypointEvent_1(event):
    var advancedRTSGameLayer = event.getRtsLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.waypointLogHelperP.onWaypointEvent_2(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.associatedAdvancedRTSGameLayer.isSelected_0():
        addWaypointFromUser_1(advancedRTSGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif advancedRTSGameLayer.shouldAddWaypointFromBuilding_0():
        addWaypointFromBuilding_1(advancedRTSGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func addWaypointFromUser_1(advancedRTSGameLayer):
    pass

func addWaypointFromBuilding_1(advancedRTSGameLayer):
    if (J.jsame(advancedRTSGameLayer, PrimaryWaypointHelper.getInstance_0().getWaypointLayer_0()) or J.jsame(advancedRTSGameLayer.getParentLayer_0(), self.associatedAdvancedRTSGameLayer.getParentLayer_0())):
        if (not self.targetList.contains_1(advancedRTSGameLayer)):
            self.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuilding_2(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if advancedRTSGameLayer.isDestroyed_0():
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Trying to add a dead: ") + J.jstr(advancedRTSGameLayer))))
                return
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.targetList.add_1(advancedRTSGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuildingList_3(self.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, self.targetList)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isWaypointListEmptyOrOnlyTargets_0():
    return false

func insertWaypoint_2(index, rtsLayer):
    if canInsertWaypoint_2(index, rtsLayer):
        self.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypoint_4(self.associatedAdvancedRTSGameLayer, index, rtsLayer, getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if rtsLayer.isDestroyed_0():
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Trying to add a dead: ") + J.jstr(rtsLayer))))
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.targetList.addAt_2(index, rtsLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypointList_5(self.associatedAdvancedRTSGameLayer, index, rtsLayer, getName_0(), self.targetList)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func move_0():
    if isMoving_0():
        setMovingFromStopped_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        setMovingFromStopped_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    setMoving_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRandomGeographicMapCellHistory_1(pathsList):
    var size = pathsList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.waypointLogHelperP.setRandomGeographicMapCellHistoryList_2(self.associatedAdvancedRTSGameLayer, pathsList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (size > 0):
        var geographicMapCellPositionBasicArrayList = BasicArrayListUtil.getInstance_0().getRandom_1(pathsList)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setGeographicMapCellHistoryPath_1(geographicMapCellPositionBasicArrayList)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setGeographicMapCellHistoryPath_1(geographicMapCellPositionBasicArrayList):
    self.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION
    if self.associatedAdvancedRTSGameLayer.showMoreCaptionStates:
        self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper_0().update_2(self.unitWaypointStrings.PATHING, BasicColorFactory.getInstance_0().GREEN)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.currentGeographicMapCellHistoryP.init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.associatedAdvancedRTSGameLayer.init_2(self.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setTrackingWaypoint_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getCompleteTimeDelayHelper_0().setStartTimeTNT_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func canInsertWaypoint_2(index, rtsLayer):
    if (self.targetList.size_0() > 4):
        pass
    elif self.targetList.contains_1(rtsLayer):
        pass
    else:
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func addBuildingChase_2(allbinaryLayer, cellPosition):
    pass

func moveAwayFromBuilding_1(buildingLayer):
    var geographicMapCellPosition = self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var list = buildingLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if list.contains_1(geographicMapCellPosition):
        if insertWaypoint_2(0, self.FAKE_WAYPOINT_LAYER):
            self.associatedAdvancedRTSGameLayer.waypointLogHelperP.moveAwayFromBuilding_1(self.associatedAdvancedRTSGameLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            setCurrentTargetLayerInterface_1(self.FAKE_WAYPOINT_LAYER)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var pathsList = buildingLayer.getMoveOutOfBuildAreaPath_1(geographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory_1(pathsList)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func needToMove_0():
    self.associatedAdvancedRTSGameLayer.waypointLogHelperP.needToMove_2(self.associatedAdvancedRTSGameLayer, self)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((isTrackingWaypoint_0() or J.jsame(self.sensorAction, SensorActionFactory.getInstance_0().EVADE)) or ((not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()) and (getCurrentTargetDistance_0() >= (((int(self.longWeaponRange + self.currentTargetLayerInterfaceP.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))))):
        self.repeatedToLong.setStartTimeTNT_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if self.repeatedToLong.isTimeTNT_0():
        var message = (J.jstrs("Repeating too long: ") + J.jstr(getMovementLogicAsString_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        ForcedLogUtil.log_2(message, self.associatedAdvancedRTSGameLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func getMovementLogicAsString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("isTrackingWaypoint: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendboolean_1(isTrackingWaypoint_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" sensorAction: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.sensorAction.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" getCurrentTargetLayerInterface: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(StringUtil.getInstance_0().toString_1(self.currentTargetLayerInterfaceP))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if not J.jsame(self.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance_0()):
        stringBuffer.append_1(" Target Range: ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.appendint_1(getCurrentTargetDistance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1(" >= ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.appendint_1((((int(self.longWeaponRange + self.currentTargetLayerInterfaceP.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func isMovingFromStopped_0():
    return self.movingFromStopped

func setMovingFromStopped_1(movingFromStopped):
    self.movingFromStopped = movingFromStopped

func setWaypointPathsList_1(waypointPathsList):
    self.waypointPathsListP = waypointPathsList

func getWaypointPathsList_0():
    return self.waypointPathsListP

func isMoving_0():
    return self.moving

func setMoving_1(moving):
    self.moving = moving

func isTrackingWaypoint_0():
    return self.trackingWaypoint

func getPossibleTargetList_0():
    return self.possibleTargetList

func setLastPathGeographicMapCellPosition_1(lastPathGeographicMapCellPosition):
    self.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition

func getLastPathGeographicMapCellPosition_0():
    return self.lastPathGeographicMapCellPosition

func setCurrentPathGeographicMapCellPosition_1(currentPathGeographicMapCellPosition):
    self.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition

func getCurrentPathGeographicMapCellPosition_0():
    return self.currentPathGeographicMapCellPosition

func setSensorAction_1(sensorAction):
    self.sensorAction = sensorAction

func getSensorAction_0():
    return self.sensorAction

func setCurrentTargetLayerInterface_1(currentTargetLayerInterface):
    self.currentTargetLayerInterfaceP = currentTargetLayerInterface

func getCurrentTargetLayerInterface_0():
    return self.currentTargetLayerInterfaceP

func setCurrentTargetDistance_1(currentTargetDistance):
    self.currentTargetDistance = currentTargetDistance

func getCurrentTargetDistance_0():
    return self.currentTargetDistance

func getCompleteTimeDelayHelper_0():
    return self.completeTimeDelayHelper

func getCurrentGeographicMapCellHistory_0():
    return self.currentGeographicMapCellHistoryP

func setTrackingWaypoint_1(trackingWaypoint):
    self.trackingWaypoint = trackingWaypoint

