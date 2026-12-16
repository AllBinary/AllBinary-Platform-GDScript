# Generated Code Do Not Modify
# package org.allbinary.game.input.form
class_name TechRTSFormInput
extends RTSFormInput

const jinterfaces_TechRTSFormInput = " "
const jclassname_TechRTSFormInput = "org.allbinary.game.input.form.TechRTSFormInput"
var EVENT_pTechRTSFormInput = null
var noMoneyGameNotificationEvent = null

func jfields_TechRTSFormInput():
    self.EVENT_pTechRTSFormInput = AllBinaryEventObject.new().jinit_AllBinaryEventObject_1(self)
    return self

func jinit_TechRTSFormInput_1(groupInterface):
    super.jinit_RTSFormInput_1(groupInterface)
    self.jfields_TechRTSFormInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var basicColorFactory = BasicColorFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.noMoneyGameNotificationEvent = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().NO_MONEY, SmallIntegerSingletonFactory.getInstance_0().getAt_1(2), basicColorFactory.WHITE, BooleanFactory.getInstance_0().FALSE)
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

func processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, itemIndex):
    super.process_1(layerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringMaker = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var technologyRTSInterfaceImageItem = item
    var rtsInterface = technologyRTSInterfaceImageItem.getRtsInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringMaker.append_1("isUpgradeable: ").appendboolean_1(rtsInterface.isUpgradeable_0())), self, commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if rtsInterface.isUpgradeable_0():
        var cost = rtsInterface.getUpgradeCost_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var capital = rtsPlayerLayerInterface.getCapital_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        stringMaker.delete_2(0, stringMaker.length_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(J.d_toString_0(stringMaker.appendint_1(cost).append_1("<=").appendint_1(capital.getTotalMoney_0())), self, commonStrings.PROCESS)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (cost <= capital.getTotalMoney_0()):
            rtsPlayerLayerInterface.add_1(BuildingSound.getInstance_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            capital.removeMoney_1(cost)
            if JThrowable.any_pending and JThrowable.pending != null: return
            rtsInterface.upgrade_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            technologyRTSInterfaceImageItem.update_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            TechEventHandler.getInstance_0().fireEvent_1(self.EVENT_pTechRTSFormInput)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            rtsPlayerLayerInterface.add_1(ErrorSound.getInstance_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (not rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface_0()):
                GameNotificationEventHandler.getInstance_0().fireEvent_1(self.noMoneyGameNotificationEvent)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

