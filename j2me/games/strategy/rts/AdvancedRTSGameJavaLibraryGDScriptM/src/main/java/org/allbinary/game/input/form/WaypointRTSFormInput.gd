# Generated Code Do Not Modify
# package org.allbinary.game.input.form
class_name WaypointRTSFormInput
extends RTSFormInput

const jinterfaces_WaypointRTSFormInput = " "
const jclassname_WaypointRTSFormInput = "org.allbinary.game.input.form.WaypointRTSFormInput"
var WAYPOINT_EVENT_pWaypointRTSFormInput = null
var dragToSpotGameNotificationEvent = null
var spotTakenGameNotificationEvent = null
var buildingCollisionGameNotificationEvent = null
var roadCollisionGameNotificationEvent = null
var newWaypointGameNotificationEvent = null
var noMoneyGameNotificationEvent = null
var isPrimaryWaypointCreator_pWaypointRTSFormInput = false
var stickyAssociatedRtsLayer_pWaypointRTSFormInput = null

func jfields_WaypointRTSFormInput():
    self.WAYPOINT_EVENT_pWaypointRTSFormInput = RTSLayerEvent.new().jinit_RTSLayerEvent_1(NullRTSLayer.jget_NULL_RTS_LAYER())
    self.stickyAssociatedRtsLayer_pWaypointRTSFormInput = NullPathFindingLayer.jget_NULL_PATH_FINDING_LAYER()
    return self

func jinit_WaypointRTSFormInput_2(groupInterface, isPrimaryWaypointCreator):
    super.jinit_RTSFormInput_1(groupInterface)
    self.jfields_WaypointRTSFormInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.isPrimaryWaypointCreator_pWaypointRTSFormInput = isPrimaryWaypointCreator
    var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var basicColorFactory = BasicColorFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.dragToSpotGameNotificationEvent = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().DRAG_TO_SPOT, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.spotTakenGameNotificationEvent = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().SPOT_TAKEN, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.buildingCollisionGameNotificationEvent = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().BUILDING_COLLISION, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.roadCollisionGameNotificationEvent = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().ROAD_COLLISION, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.newWaypointGameNotificationEvent = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().NEW_WAYPOINT, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.noMoneyGameNotificationEvent = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().NO_MONEY, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    super.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCompositeInterface = allBinaryGameLayerManager
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dragToSpotGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.spotTakenGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buildingCollisionGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.roadCollisionGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newWaypointGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.noMoneyGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func processAtPoint_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point):
    super.process_1(layerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (isStickyItemSelected_0() or J.jsame(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance_0())):
        if (isStickyItemSelected_0() and J.jsame(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance_0())):
            var geographicMapCompositeInterface = layerManager
            var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
            if JThrowable.any_pending and JThrowable.pending != null: return
            var allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var x = (((int(point.getX_0() + allBinaryTiledLayer.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var y = (((int(point.getY_0() + allBinaryTiledLayer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY_2(x, y)
            if JThrowable.any_pending and JThrowable.pending != null: return
            processCellPosition_3(rtsPlayerLayerInterface, layerManager, geographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
                GameNotificationEventHandler.getInstance_0().fireEvent_1(self.dragToSpotGameNotificationEvent)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
            GameNotificationEventHandler.getInstance_0().fireEvent_1(self.spotTakenGameNotificationEvent)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processCellPosition_3(rtsPlayerLayerInterface, layerManager, geographicMapCellPosition):
    var itemIndex = getSelectedStickyItemIndex_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(self.newUnconstructedRTSLayerInterfaceArray[itemIndex], CollidableDestroyableDamageableLayer.getNullInstance_0()):
        self.newUnconstructedRTSLayerInterfaceArray[itemIndex] = getInstance_3(layerManager, getSelectedStickyItem_0(), geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var cellPoint = geographicMapCellPosition.getPoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var rtsLayer = self.newUnconstructedRTSLayerInterfaceArray[itemIndex]
        rtsLayer.setPosition_3(cellPoint.getX_0(), cellPoint.getY_0(), rtsLayer.getZP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        var geographicMapCompositeInterface = rtsLayer.allBinaryGameLayerManagerP
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        if JThrowable.any_pending and JThrowable.pending != null: return
        rtsLayer.geographicMapCellPositionAreaBase.update_1(geographicMapInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    attemptBuild_4(rtsPlayerLayerInterface, layerManager, self.newUnconstructedRTSLayerInterfaceArray[itemIndex], itemIndex)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processStickyGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index):
    self.logUtil.putF_3((J.jstrs("Set Sticking Item: ") + J.jstr(item)), self, "processSticky")
    if JThrowable.any_pending and JThrowable.pending != null: return
    setSelectedStickyItem_1(item)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setSelectedStickyItemIndex_1(index)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setStickyItemSelected_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stickyAssociatedRtsLayer_pWaypointRTSFormInput = associatedRtsLayer
    getHashtable_0().put_2(Layer.jget_ID(), associatedRtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func attemptBuild_4(rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex):
    self.logUtil.putF_3((J.jstrs("Layer: ") + J.jstr(layerInterface)), self, "attemptBuild")
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (layerInterface == null):
        self.logUtil.put_4("Layer was null", self, "attemptBuild", Exception.new().jinit_Exception_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
    var list = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (DropCellPositionHistory.getInstance_0().anyCellPositionWithDrop_1(list) or WaypointCellPositionHistory.getInstance_0().anyCellPositionWithDrop_1(list)):
        rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
            GameNotificationEventHandler.getInstance_0().fireEvent_1(self.buildingCollisionGameNotificationEvent)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var geographicMapCompositeInterface = layerManager
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var geographicMapCellType = null
    if true:
        var index = list.size_0()
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp20 = index
            if not ((jtemp20 >= 0)): break
            geographicMapCellType = geographicMapInterface.getCellTypeAt_1(list.get_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if raceTrackGeographicMapCellTypeFactory.isPath_1(geographicMapCellType):
                rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
                    GameNotificationEventHandler.getInstance_0().fireEvent_1(self.roadCollisionGameNotificationEvent)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                if JThrowable.any_pending and JThrowable.pending != null: return false
                return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var cost = layerInterface.getCost_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var capital = rtsPlayerLayerInterface.getCapital_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1("Trying to Build: ")
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(layerInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(" for: $")
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.appendint_1(cost)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(" with ")
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.appendint_1(capital.getTotalMoney_0())
    if JThrowable.any_pending and JThrowable.pending != null: return false
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "attemptBuild")
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (cost <= capital.getTotalMoney_0()):
        layerInterface.construct_1(rtsPlayerLayerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        self.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer.getNullInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        capital.removeMoney_1(cost)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        WaypointCellPositionHistory.getInstance_0().addList_2(list, layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY_2(layerInterface.getXP_0(), layerInterface.getYP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var waypointLayer = layerInterface
        addWayPoint_1(waypointLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var rtsPlayerGameInput = rtsPlayerLayerInterface.getPlayerGameInput_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        rtsPlayerGameInput.setSelectedRTSLayer_2(layerInterface, geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface
        advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0().addWaypoint_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        layerManager.append_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var waypointAvancedRTSGameLayer = waypointLayer
        rtsPlayerLayerInterface.add_1(waypointAvancedRTSGameLayer.getWaypointBehavior_0().getWaypoint_0().getSound_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
            GameNotificationEventHandler.getInstance_0().fireEvent_1(self.newWaypointGameNotificationEvent)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    else:
        rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
            GameNotificationEventHandler.getInstance_0().fireEvent_1(self.noMoneyGameNotificationEvent)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func addWayPoint_1(layerInterface):
    var stickyAssociatedAdvandedRtsLayer = self.stickyAssociatedRtsLayer_pWaypointRTSFormInput
    var list = stickyAssociatedAdvandedRtsLayer.getWaypointBehavior_0().getOwnedWaypointList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    RTSLayerUtil.getInstance_0().destroyAndClear_1(list)
    if JThrowable.any_pending and JThrowable.pending != null: return
    list.add_1(layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.isPrimaryWaypointCreator_pWaypointRTSFormInput:
        PrimaryWaypointHelper.getInstance_0().setWaypointLayer_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.WAYPOINT_EVENT_pWaypointRTSFormInput.setRtsLayer_1(layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    WaypointEventHandlerFactory.getInstance_1(layerInterface.getGroupInterface_0()[0]).fireEvent_1(self.WAYPOINT_EVENT_pWaypointRTSFormInput)
    if JThrowable.any_pending and JThrowable.pending != null: return

