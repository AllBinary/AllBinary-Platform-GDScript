# Generated Code Do Not Modify
# package org.allbinary.game.input.form
class_name CompositeRTSFormInput
extends RTSFormInput

const jinterfaces_CompositeRTSFormInput = " "
const jclassname_CompositeRTSFormInput = "org.allbinary.game.input.form.CompositeRTSFormInput"
var rtsFormInputArray = null
var itemIndex = null
var isPrimaryWaypointCreator = false

func jfields_CompositeRTSFormInput():
    return self

func jinit_CompositeRTSFormInput_3(groupInterface, isPrimaryWaypointCreator, itemIndex):
    super.jinit_RTSFormInput_1(groupInterface)
    self.jfields_CompositeRTSFormInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.itemIndex = itemIndex
    self.isPrimaryWaypointCreator = isPrimaryWaypointCreator
    self.rtsFormInputArray = J.jnewarray(2, null)
    self.rtsFormInputArray[0] = WaypointRTSFormInput.new().jinit_WaypointRTSFormInput_2(self.groupInterfaceArray, isPrimaryWaypointCreator)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rtsFormInputArray[1] = UnitRTSFormInput.new().jinit_UnitRTSFormInput_1(self.groupInterfaceArray)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    super.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCompositeInterface = allBinaryGameLayerManager
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(self.rtsFormInputArray)
    if true:
        var index = 0
        while (index < size):
            self.rtsFormInputArray[index].setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processAtPoint_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point):
    var scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var index = scrollSelectionForm.getSelectedIndexForPoint_1(point)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (isStickyItemSelected_0() and J.jsame(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance_0())):
        if (getSelectedStickyItemIndex_0() <= self.itemIndex[0]):
            self.rtsFormInputArray[0].processAtPoint_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (index > self.itemIndex[0]):
        self.rtsFormInputArray[1].processAtPoint_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs(CommonLabels.getInstance_0().INDEX_LABEL) + J.jstr(index))) + J.jstrs(" > "))) + J.jstr(self.itemIndex[0])), self, commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (isStickyItemSelected_0() and J.jsame(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance_0())):
        if (getSelectedStickyItemIndex_0() <= self.itemIndex[0]):
            self.rtsFormInputArray[0].processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (index > self.itemIndex[0]):
        self.rtsFormInputArray[1].processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processSticky_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point):
    return self.rtsFormInputArray[0].processSticky_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point)

func processStickyGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index):
    self.rtsFormInputArray[0].processStickyGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getSelectedStickyItemIndex_0():
    return self.rtsFormInputArray[0].getSelectedStickyItemIndex_0()

func isStickyItemSelected_0():
    return self.rtsFormInputArray[0].isStickyItemSelected_0()

func setStickyItemSelected_1(stickyItemSelected):
    self.rtsFormInputArray[0].setStickyItemSelected_1(stickyItemSelected)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getSelectedStickyItem_0():
    return self.rtsFormInputArray[0].getSelectedStickyItem_0()

func setSelectedStickyItem_1(selectedStickyItem):
    self.rtsFormInputArray[0].setSelectedStickyItem_1(selectedStickyItem)
    if JThrowable.any_pending and JThrowable.pending != null: return

