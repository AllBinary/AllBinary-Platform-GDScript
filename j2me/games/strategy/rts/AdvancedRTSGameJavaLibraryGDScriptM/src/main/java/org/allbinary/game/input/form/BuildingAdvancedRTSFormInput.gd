# Generated Code Do Not Modify
# package org.allbinary.game.input.form
class_name BuildingAdvancedRTSFormInput
extends BuildingRTSFormInput

const jinterfaces_BuildingAdvancedRTSFormInput = " "
const jclassname_BuildingAdvancedRTSFormInput = "org.allbinary.game.input.form.BuildingAdvancedRTSFormInput"
var atLeastOneHouseGameNotificationEvent = null
var BUILD_BUILDING_RTS_LAYER_EVENT_pBuildingAdvancedRTSFormInput = null

func jfields_BuildingAdvancedRTSFormInput():
    self.BUILD_BUILDING_RTS_LAYER_EVENT_pBuildingAdvancedRTSFormInput = RTSLayerEvent.new().jinit_RTSLayerEvent_1(NullPathFindingLayer.jget_NULL_PATH_FINDING_LAYER())
    return self

func jinit_BuildingAdvancedRTSFormInput_2(groupInterface, isUnitProducer):
    super.jinit_BuildingRTSFormInput_2(groupInterface, isUnitProducer)
    self.jfields_BuildingAdvancedRTSFormInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var basicColorFactory = BasicColorFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.atLeastOneHouseGameNotificationEvent = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, "Build At Least One House First", SmallIntegerSingletonFactory.getInstance_0().getAt_1(2), basicColorFactory.WHITE, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    super.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCompositeInterface = allBinaryGameLayerManager
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.atLeastOneHouseGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func isPositionBlocked_0():
    if (DropCellPositionHistory.getInstance_0().isCellPositionWithDrop_1(getSelectedGeographicCellPosition_0()) or WaypointCellPositionHistory.getInstance_0().isCellPositionWithDrop_1(getSelectedGeographicCellPosition_0())):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isBuildAttemptValid_2(rtsPlayerLayerInterface, layerInterface):
    var advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface
    var advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var totalHouses = advancedPlayerOwnedRTSLayers.getHouseList_0().size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((totalHouses < 1) and (J.s_indexOf_1(layerInterface.getName_0(), " House") < 0)):
        rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
            GameNotificationEventHandler.getInstance_0().fireEvent_1(self.atLeastOneHouseGameNotificationEvent)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return super.isBuildAttemptValid_2(rtsPlayerLayerInterface, layerInterface)

func add_3(rtsPlayerLayerInterface, layerManager, layerInterface):
    self.BUILD_BUILDING_RTS_LAYER_EVENT_pBuildingAdvancedRTSFormInput.setRtsLayer_1(layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BuildingEventHandler.getInstance_0().fireEvent_1(self.BUILD_BUILDING_RTS_LAYER_EVENT_pBuildingAdvancedRTSFormInput)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (rtsPlayerLayerInterface).isLocalPlayer_0():
        LocalPlayerBuildingEventHandler.getInstance_0().fireEvent_1(self.BUILD_BUILDING_RTS_LAYER_EVENT_pBuildingAdvancedRTSFormInput)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.add_3(rtsPlayerLayerInterface, layerManager, layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

