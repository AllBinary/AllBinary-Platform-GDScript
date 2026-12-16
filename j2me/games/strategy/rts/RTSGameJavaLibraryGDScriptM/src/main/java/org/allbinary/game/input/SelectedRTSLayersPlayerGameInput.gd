# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name SelectedRTSLayersPlayerGameInput
extends PlayerGameInput

const jinterfaces_SelectedRTSLayersPlayerGameInput = " "
const jclassname_SelectedRTSLayersPlayerGameInput = "org.allbinary.game.input.SelectedRTSLayersPlayerGameInput"
var inputProcessorArray = null
var list_pSelectedRTSLayersPlayerGameInput = null
var isSingleKeyProcessing = false
var selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = null
var preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = null
var paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = null
var rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput = null
var selectRTSLayerVisitorInterface_pSelectedRTSLayersPlayerGameInput = null
var upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = null
var noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = null
var downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = null

func jfields_SelectedRTSLayersPlayerGameInput():
    self.inputProcessorArray = J.jnewarray(InputFactory.getInstance_0().MAX, null)
    self.isSingleKeyProcessing = (Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().SINGLE_KEY_REPEAT_PRESS) or Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().SINGLE_KEY_PRESS))
    self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    return self

func jinit_SelectedRTSLayersPlayerGameInput_5(towerInfoPaintable, rtsPlayerLayerInterface, list, playerInputId, selectRTSLayerVisitorFactoryInterface):
    super.jinit_PlayerGameInput_3(list, BasicArrayListD.new().jinit_BasicArrayListD_0(), playerInputId)
    self.jfields_SelectedRTSLayersPlayerGameInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initInputProcessors_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput = rtsPlayerLayerInterface
    self.list_pSelectedRTSLayersPlayerGameInput = list
    self.selectRTSLayerVisitorInterface_pSelectedRTSLayersPlayerGameInput = selectRTSLayerVisitorFactoryInterface.create_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var basicColorFactory = BasicColorFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().UPGRADE, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().NO_MONEY, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().DOWNGRADE, smallIntegerSingletonFactory.getAt_1(2), basicColorFactory.PINK, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    var geographicMapCompositeInterface = allBinaryGameLayerManager
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func isSelected_1(rtsLayer):
    if self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.contains_1(rtsLayer):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func upgrade_0():
    var anyChanged = false
    if true:
        var index = (((int(self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var rtsLayer = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if rtsLayer.isUpgradeable_0():
                var capital = self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput.getCapital_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                var upgradeCost = rtsLayer.getUpgradeCost_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (upgradeCost <= capital.getTotalMoney_0()):
                    anyChanged = true
                    self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput.add_1(UpgradeSound.getInstance_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    rtsLayer.upgrade_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    capital.removeMoney_1(upgradeCost)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    if (not self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput.implmentsArtificialIntelligenceCompositeInterface_0()):
                        GameNotificationEventHandler.getInstance_0().fireEvent_1(self.upgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                else:
                    self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput.add_1(ErrorSound.getInstance_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    if (not self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput.implmentsArtificialIntelligenceCompositeInterface_0()):
                        GameNotificationEventHandler.getInstance_0().fireEvent_1(self.noMoneyGameNotificationEvent_pSelectedRTSLayersPlayerGameInput)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if anyChanged:
        var rtsPlayerGameInput = (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput.getPlayerGameInput_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        rtsPlayerGameInput.updatePaintable_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func downgrade_0():
    var anyChanged = false
    if true:
        var index = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.size_0()
        var jfor1 = true
        while true:
            if jfor1:
                jfor1 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp16 = index
            if not ((jtemp16 >= 0)): break
            var rtsLayer = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if rtsLayer.isDowngradeable_0():
                anyChanged = true
                self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput.add_1(DowngradeSound.getInstance_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
                var downgradeCost = rtsLayer.getDowngradeCost_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                rtsLayer.downgrade_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                var capital = self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput.getCapital_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                capital.addMoney_1(downgradeCost)
                if JThrowable.any_pending and JThrowable.pending != null: return
                if (not self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput.implmentsArtificialIntelligenceCompositeInterface_0()):
                    GameNotificationEventHandler.getInstance_0().fireEvent_1(self.downgradeGameNotificationEvent_pSelectedRTSLayersPlayerGameInput)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if anyChanged:
        var rtsPlayerGameInput = (self.rtsPlayerLayerInterface_pSelectedRTSLayersPlayerGameInput.getPlayerGameInput_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        rtsPlayerGameInput.updatePaintable_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func initInputProcessors_0():
    self.inputProcessorArray[Canvas.jget_KEY_NUM1()] = SelectedRTSLayersPlayerUpgradeGameInputProcessor.new().jinit_SelectedRTSLayersPlayerUpgradeGameInputProcessor_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputProcessorArray[Canvas.jget_KEY_NUM3()] = SelectedRTSLayersPlayerDowngradeGameInputProcessor.new().jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    GameInputProcessorUtil.init_1(self.inputProcessorArray)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processInputKey_1(key):
    if (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput != null):
        self.inputProcessorArray[key].processEvent_2(AllBinaryGameLayerManager.getNullInstance_0(), GameKeyEvent.jget_NONE())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processInput_1(layerManager):
    while true:
        var size = self.list_pSelectedRTSLayersPlayerGameInput.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var key = 0
        if true:
            var index = 0
            while (index < size):
                var gameKeyEvent = self.list_pSelectedRTSLayersPlayerGameInput.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                key = gameKeyEvent.getKey_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                processInputKey_1(key)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if self.isSingleKeyProcessing:
            clear_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            update_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.gameInputStrings.PROCESS_INPUT, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getSelectedBasicArrayList_0():
    return self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput

func addSelectedRTSLayer_1(selectedLayer):
    self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance_0()):
        deselectAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        if (not self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.contains_1(selectedLayer)):
            self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.add_1(selectedLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput

func setSelectedRTSLayer_1(selectedLayer):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Selected Layer: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (selectedLayer != null):
        stringBuffer.append_1(selectedLayer.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "setSelectedRTSLayer")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.selectRTSLayerVisitorInterface_pSelectedRTSLayersPlayerGameInput.visit_1(selectedLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    deselectAll_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.size_0() > 0):
        getPreSelectedRTSLayersList_0().clear_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var tempList = getPreSelectedRTSLayersList_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput
        self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = tempList
        self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Preselected: ").append_1(J.d_toString_0(self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput))), self, "setSelectedRTSLayer")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance_0()):
        self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.add_1(selectedLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput

func getLastSelectedRtsLayer_0():
    if isAnyRTSLayerSelected_0():
        return self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.get_1((((int(self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    else:
        return CollidableDestroyableDamageableLayer.getNullInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func selectAllPreselected_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Select all Preselected: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(J.d_toString_0(self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "selectAllPreselected")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = (((int(self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var rtsLayer = self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            rtsLayer.select_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func deselectAllPreselected_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1("Deselect all Preselected: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(J.d_toString_0(self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "deselectAllPreselected")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = (((int(self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var rtsLayer = self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            rtsLayer.deselect_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func deselectAll_0():
    if true:
        var index = (((int(self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var rtsLayer = self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            rtsLayer.deselect_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isAnyRTSLayerSelected_0():
    if (self.selectedRTSLayersList_pSelectedRTSLayersPlayerGameInput.size_0() == 0):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func getPaintSelectedRTSLayersList_0():
    return self.paintSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput

func getPreSelectedRTSLayersList_0():
    return self.preSelectedRTSLayersList_pSelectedRTSLayersPlayerGameInput

