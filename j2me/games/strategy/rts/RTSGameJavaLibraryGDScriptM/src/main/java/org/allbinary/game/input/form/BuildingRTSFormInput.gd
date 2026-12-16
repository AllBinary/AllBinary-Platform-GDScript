# Generated Code Do Not Modify
# package org.allbinary.game.input.form
class_name BuildingRTSFormInput
extends RTSFormInput

const jinterfaces_BuildingRTSFormInput = " "
const jclassname_BuildingRTSFormInput = "org.allbinary.game.input.form.BuildingRTSFormInput"
var isUnitProducer_pBuildingRTSFormInput = false
var buildOnPathGameNotificationEvent_pBuildingRTSFormInput = null
var spotTakenGameNotificationEvent_pBuildingRTSFormInput = null
var selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput = null
var roadCollisionGameNotificationEvent_pBuildingRTSFormInput = null
var noMoneyGameNotificationEvent_pBuildingRTSFormInput = null
var buildingCollisionGameNotificationEvent_pBuildingRTSFormInput = null
var structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput = null
var buildingGameNotificationEvent_pBuildingRTSFormInput = null
var mapEdgeGameNotificationEvent_pBuildingRTSFormInput = null
var dropCellPositionHistory_pBuildingRTSFormInput = null

func jfields_BuildingRTSFormInput():
    self.dropCellPositionHistory_pBuildingRTSFormInput = DropCellPositionHistory.getInstance_0()
    return self

func jinit_BuildingRTSFormInput_2(groupInterface, isUnitProducer):
    super.jinit_RTSFormInput_1(groupInterface)
    self.jfields_BuildingRTSFormInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.isUnitProducer_pBuildingRTSFormInput = isUnitProducer
    var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var basicColorFactory = BasicColorFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.buildOnPathGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().BUILD_ON_PATH, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.spotTakenGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().SPOT_TAKEN, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().SELECT_BUILD_SPOT, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.roadCollisionGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().ROAD_COLLISION, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.noMoneyGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().NO_MONEY, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().BUILDING_COLLISION, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().STRUCTURE_TO_CLOSE, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.buildingGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().BUILDING, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.mapEdgeGameNotificationEvent_pBuildingRTSFormInput = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().MAP_EDGE, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    super.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCompositeInterface = allBinaryGameLayerManager
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buildOnPathGameNotificationEvent_pBuildingRTSFormInput.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.spotTakenGameNotificationEvent_pBuildingRTSFormInput.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.roadCollisionGameNotificationEvent_pBuildingRTSFormInput.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.noMoneyGameNotificationEvent_pBuildingRTSFormInput.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buildingGameNotificationEvent_pBuildingRTSFormInput.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mapEdgeGameNotificationEvent_pBuildingRTSFormInput.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex):
    super.process_1(layerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    buildFromMotionInput_4(rtsPlayerLayerInterface, layerManager, item, itemIndex)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isPositionBlocked_0():
    return self.dropCellPositionHistory_pBuildingRTSFormInput.isCellPositionWithDrop_1(getSelectedGeographicCellPosition_0())

func isDemoLocked_1(item):
    var factoryItem = item
    var layerInterfaceFactoryInterface = factoryItem.getLayerInterfaceFactoryInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (LockedUtil.getInstance_0().isLocked_0() and layerInterfaceFactoryInterface.isDemoLocked_0()):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func buildFromMotionInput_4(rtsPlayerLayerInterface, layerManager, item, itemIndex):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(commonStrings.START, self, "buildFromMotionInput")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (layerManager == null):
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCompositeInterface = layerManager
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    if isDemoLocked_1(item):
        rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        LockedFeatureNotificationUtil.getInstance_0().fireWithColor_1(geographicMapInterface.getForegroundBasicColor_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCellPosition = getSelectedGeographicCellPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
        if (not isPositionBlocked_0()):
            var geographicMapCellType = geographicMapInterface.getCellTypeAt_1(geographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (not raceTrackGeographicMapCellTypeFactory.isPath_1(geographicMapCellType)):
                if J.jsame(self.newUnconstructedRTSLayerInterfaceArray[itemIndex], CollidableDestroyableDamageableLayer.getNullInstance_0()):
                    self.newUnconstructedRTSLayerInterfaceArray[itemIndex] = getInstance_3(layerManager, item, geographicMapCellPosition)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                else:
                    var positionedLayer = self.newUnconstructedRTSLayerInterfaceArray[itemIndex]
                    var cellPoint = geographicMapCellPosition.getPoint_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    positionedLayer.setPosition_3(cellPoint.getX_0(), cellPoint.getY_0(), cellPoint.getZ_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    positionedLayer.geographicMapCellPositionAreaBase.update_1(geographicMapInterface)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                var rtsLayer = self.newUnconstructedRTSLayerInterfaceArray[itemIndex]
                attemptBuild_4(rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex)
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
                    GameNotificationEventHandler.getInstance_0().fireEvent_1(self.buildOnPathGameNotificationEvent_pBuildingRTSFormInput)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
                GameNotificationEventHandler.getInstance_0().fireEvent_1(self.spotTakenGameNotificationEvent_pBuildingRTSFormInput)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
            GameNotificationEventHandler.getInstance_0().fireEvent_1(self.selectBuildSpotGameNotificationEvent_pBuildingRTSFormInput)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func attemptBuild_4(rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Layer: ").append_1(StringUtil.getInstance_0().toString_1(layerInterface))), self, "attemptBuild")
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
    var occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not isBuildAttemptValid_2(rtsPlayerLayerInterface, layerInterface)):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var geographicMapCellType = null
    if true:
        var index = (((int(occupyList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var geographicMapCompositeInterface = layerManager
            var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
            if JThrowable.any_pending and JThrowable.pending != null: return false
            geographicMapCellType = geographicMapInterface.getCellTypeAt_1(occupyList.get_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return false
            var raceTrackGeographicMapCellTypeFactory = geographicMapInterface.getGeographicMapCellTypeFactory_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if raceTrackGeographicMapCellTypeFactory.isPath_1(geographicMapCellType):
                rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
                    GameNotificationEventHandler.getInstance_0().fireEvent_1(self.roadCollisionGameNotificationEvent_pBuildingRTSFormInput)
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                if JThrowable.any_pending and JThrowable.pending != null: return false
                return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index - 1)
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
        add_3(rtsPlayerLayerInterface, layerManager, layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    else:
        rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
            GameNotificationEventHandler.getInstance_0().fireEvent_1(self.noMoneyGameNotificationEvent_pBuildingRTSFormInput)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isBuildAttemptValid_2(rtsPlayerLayerInterface, layerInterface):
    var geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
    var occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if self.dropCellPositionHistory_pBuildingRTSFormInput.anyCellPositionWithDrop_1(occupyList):
        rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
            GameNotificationEventHandler.getInstance_0().fireEvent_1(self.buildingCollisionGameNotificationEvent_pBuildingRTSFormInput)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (self.isUnitProducer_pBuildingRTSFormInput and self.dropCellPositionHistory_pBuildingRTSFormInput.anyCellPositionWithDrop_1(geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0())):
        rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
            GameNotificationEventHandler.getInstance_0().fireEvent_1(self.structureToCloseCollisionGameNotificationEvent_pBuildingRTSFormInput)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    else:
        if isSurroundingCellsOffMap_1(layerInterface):
            rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
                GameNotificationEventHandler.getInstance_0().fireEvent_1(self.mapEdgeGameNotificationEvent_pBuildingRTSFormInput)
                if JThrowable.any_pending and JThrowable.pending != null: return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func add_3(rtsPlayerLayerInterface, layerManager, layerInterface):
    var geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
    var occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dropCellPositionHistory_pBuildingRTSFormInput.addAll_2(occupyList, layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rtsPlayerGameInput = rtsPlayerLayerInterface.getPlayerGameInput_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    rtsPlayerGameInput.setSelectedRTSLayer_2(layerInterface, getSelectedGeographicCellPosition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    layerManager.append_1(layerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    rtsPlayerLayerInterface.add_1(BuildingSound.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
        GameNotificationEventHandler.getInstance_0().fireEvent_1(self.buildingGameNotificationEvent_pBuildingRTSFormInput)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isSurroundingCellsOffMap_1(layerInterface):
    var geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase
    var occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var occupySize = occupyList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var surroundSize = surroundList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1("occupySize: ")
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.appendint_1(occupySize)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(" surroundSize: ")
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.appendint_1(surroundSize)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(" surroundList: ")
    if JThrowable.any_pending and JThrowable.pending != null: return false
    stringBuffer.append_1(StringUtil.getInstance_0().toString_1(surroundList))
    if JThrowable.any_pending and JThrowable.pending != null: return false
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "isSurroundingCellsOffMap")
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var isSurroundOffMap = false
    if ((occupySize == 1) and (surroundSize != 8)):
        isSurroundOffMap = true
    elif ((occupySize == 4) and (surroundSize != 12)):
        isSurroundOffMap = true
    if ((occupySize == 0) or isSurroundOffMap):
        return true
    else:
        return false

