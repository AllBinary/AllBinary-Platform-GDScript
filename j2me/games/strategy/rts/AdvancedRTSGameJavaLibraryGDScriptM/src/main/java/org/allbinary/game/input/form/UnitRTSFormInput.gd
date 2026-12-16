# Generated Code Do Not Modify
# package org.allbinary.game.input.form
class_name UnitRTSFormInput
extends RTSFormInput

const jinterfaces_UnitRTSFormInput = " "
const jclassname_UnitRTSFormInput = "org.allbinary.game.input.form.UnitRTSFormInput"
var noMoneyGameNotificationEvent = null
var newUnitGameNotificationEvent = null
static var DECAL_ID = null
static func jget_DECAL_ID():
    jclinit_UnitRTSFormInput()
    return DECAL_ID
static func jset_DECAL_ID(value):
    jclinit_UnitRTSFormInput()
    DECAL_ID = value
    return value

static var jclinitstate_UnitRTSFormInput = false
static func jclinit_UnitRTSFormInput():
    if jclinitstate_UnitRTSFormInput:
        return
    jclinitstate_UnitRTSFormInput = true
    DECAL_ID = SmallIntegerSingletonFactory.getInstance_0().getAt_1(23)

func jfields_UnitRTSFormInput():
    return self

func jinit_UnitRTSFormInput_1(groupInterface):
    jclinit_UnitRTSFormInput()
    super.jinit_RTSFormInput_1(groupInterface)
    self.jfields_UnitRTSFormInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var basicColorFactory = BasicColorFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.noMoneyGameNotificationEvent = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().NO_MONEY, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.newUnitGameNotificationEvent = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().NEW_UNIT, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.WHITE, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getHashtable_0().put_2(WorkWaypoint.jget_ID(), smallIntegerSingletonFactory.getAt_1(50))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    super.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCompositeInterface = allBinaryGameLayerManager
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.noMoneyGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newUnitGameNotificationEvent.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex):
    super.process_1(layerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var associatedRtsLayer2 = associatedRtsLayer
    var geographicMapCellPositionArea = associatedRtsLayer2.geographicMapCellPositionAreaBase
    var geographicMapCellPosition = geographicMapCellPositionArea.getNextSurroundingGeographicMapCellPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getHashtable_0().put_2(Layer.jget_ID(), associatedRtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getHashtable_0().put_2(UnitRTSFormInput.DECAL_ID, (rtsPlayerLayerInterface).getDecalBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(self.newUnconstructedRTSLayerInterfaceArray[itemIndex], CollidableDestroyableDamageableLayer.getNullInstance_0()):
        self.newUnconstructedRTSLayerInterfaceArray[itemIndex] = getInstance_3(layerManager, item, geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var selectedCellPoint = geographicMapCellPosition.getPoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var positionedLayer = self.newUnconstructedRTSLayerInterfaceArray[itemIndex]
        positionedLayer.setPosition_3(selectedCellPoint.getX_0(), selectedCellPoint.getY_0(), positionedLayer.getZP_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        var geographicMapCompositeInterface = positionedLayer.allBinaryGameLayerManagerP
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        if JThrowable.any_pending and JThrowable.pending != null: return
        positionedLayer.geographicMapCellPositionAreaBase.update_1(geographicMapInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var cellPoint = geographicMapCellPosition.getMidPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rtsLayer = self.newUnconstructedRTSLayerInterfaceArray[itemIndex]
    rtsLayer.setPosition_3((((int(cellPoint.getX_0() - rtsLayer.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(cellPoint.getY_0() - rtsLayer.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), rtsLayer.getZP_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    attemptBuild_5(associatedRtsLayer2, rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex)
    if JThrowable.any_pending and JThrowable.pending != null: return

func attemptBuild_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, layerInterface, itemIndex):
    var cost = layerInterface.getCost_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var capital = rtsPlayerLayerInterface.getCapital_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Trying to Build: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(layerInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" for: $")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(cost)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(" with ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(capital.getTotalMoney_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "attemptBuild")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (cost <= capital.getTotalMoney_0()):
        layerInterface.construct_1(rtsPlayerLayerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer.getNullInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        rtsPlayerLayerInterface.add_1(BuildingSound.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        capital.removeMoney_1(cost)
        if JThrowable.any_pending and JThrowable.pending != null: return
        AssignWaypointsUtil.getInstance_0().set_2(layerInterface, associatedRtsLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        layerManager.appendAt_2(layerInterface, PlayersSingletonFactory.jget_total())
        if JThrowable.any_pending and JThrowable.pending != null: return
        var advancedRTSPlayerLayerInterface = rtsPlayerLayerInterface
        var advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        advancedPlayerOwnedRTSLayers.addUnit_1(layerInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
            GameNotificationEventHandler.getInstance_0().fireEvent_1(self.newUnitGameNotificationEvent)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
            GameNotificationEventHandler.getInstance_0().fireEvent_1(self.noMoneyGameNotificationEvent)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

