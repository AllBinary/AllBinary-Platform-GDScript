# Generated Code Do Not Modify
# package org.allbinary.game.input.form
class_name RTSFormInput
extends JObject

const jinterfaces_RTSFormInput = " "
const jclassname_RTSFormInput = "org.allbinary.game.input.form.RTSFormInput"
var logUtil = null
var groupCommonFactory_pRTSFormInput = null
var hashtable_pRTSFormInput = null
var newUnconstructedRTSLayerInterfaceArray = null
var groupInterfaceArray = null
var selectedGeographicCellPosition_pRTSFormInput = null
var stickyItemSelected_pRTSFormInput = false
var selectedStickyItemIndex_pRTSFormInput = 0
var selectedStickyItem_pRTSFormInput = null

func jfields_RTSFormInput():
    self.logUtil = LogUtil.getInstance_0()
    self.groupCommonFactory_pRTSFormInput = GroupCommonFactory.getInstance_0()
    self.hashtable_pRTSFormInput = StdUtil.getInstance_0().createHashtable_0()
    self.newUnconstructedRTSLayerInterfaceArray = J.jnewarray(7, null)
    self.selectedGeographicCellPosition_pRTSFormInput = SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    self.selectedStickyItem_pRTSFormInput = ABCustomItem.getNullInstance_0()
    return self

func jinit_RTSFormInput_1(groupInterfaceArray):
    super.jinit_JObject_0()
    self.jfields_RTSFormInput()
    var size = J.jlen(self.newUnconstructedRTSLayerInterfaceArray)
    if true:
        var index = 0
        while (index < size):
            self.newUnconstructedRTSLayerInterfaceArray[index] = CollidableDestroyableDamageableLayer.getNullInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.groupInterfaceArray = groupInterfaceArray
    self.hashtable_pRTSFormInput.put_2(DirectionFactory.getInstance_0().NAME, DirectionFactory.getInstance_0().DOWN)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (groupInterfaceArray != null):
        self.hashtable_pRTSFormInput.put_2(self.groupCommonFactory_pRTSFormInput.ID, groupInterfaceArray)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    pass

func processAtPoint_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point):
    var index = getIndexAt_2(rtsPlayerLayerInterface, point)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (index < 0):
        return
    var scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var item = scrollSelectionForm.get_1(index)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (item == null):
        return
    processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
    if JThrowable.any_pending and JThrowable.pending != null: return

func process_1(layerManager):
    setAllBinaryGameLayerManager_1(layerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index):
    pass

func processSticky_4(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, point):
    var index = getIndexAt_2(rtsPlayerLayerInterface, point)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (index < 0):
        return false
    var scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var item = scrollSelectionForm.get_1(index)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (item == null):
        return false
    processStickyGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func processStickyGameSpecific_5(associatedRtsLayer, rtsPlayerLayerInterface, layerManager, item, index):
    pass

func getItemAt_2(rtsPlayerLayerInterface, point):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Point: ").append_1(StringUtil.getInstance_0().toString_1(point))), self, "getItemAt")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return scrollSelectionForm.getSelectedItem_1(point)

func getIndexAt_2(rtsPlayerLayerInterface, point):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Point: ").append_1(StringUtil.getInstance_0().toString_1(point))), self, "getItemAt")
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var scrollSelectionForm = rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return scrollSelectionForm.getSelectedIndexForPoint_1(point)

func getInstance_3(layerManager, aItem, geographicMapCellPosition):
    var item = aItem
    var layerInterfaceFactoryInterface = item.getLayerInterfaceFactoryInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var cellPoint = geographicMapCellPosition.getPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (layerInterfaceFactoryInterface != null):
        self.hashtable_pRTSFormInput.put_2(AllBinaryGameLayerManager.jget_ID(), layerManager)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return layerInterfaceFactoryInterface.getNextInstance_4(getHashtable_0(), cellPoint.getX_0(), cellPoint.getY_0(), cellPoint.getZ_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return CollidableDestroyableDamageableLayer.getNullInstance_0()

func getSelectedGeographicCellPosition_0():
    return self.selectedGeographicCellPosition_pRTSFormInput

func setSelectedGeographicCellPosition_1(selectedGeographicCellPosition):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Selected GeographicMapCellPosition: ").append_1(J.d_toString_0(selectedGeographicCellPosition))), self, "setSelectedGeographicCellPosition")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.selectedGeographicCellPosition_pRTSFormInput = selectedGeographicCellPosition

func isStickyItemSelected_0():
    return self.stickyItemSelected_pRTSFormInput

func setStickyItemSelected_1(stickyItemSelected):
    self.stickyItemSelected_pRTSFormInput = stickyItemSelected

func getSelectedStickyItem_0():
    return self.selectedStickyItem_pRTSFormInput

func setSelectedStickyItem_1(selectedStickyItem):
    self.selectedStickyItem_pRTSFormInput = selectedStickyItem

func getSelectedStickyItemIndex_0():
    return self.selectedStickyItemIndex_pRTSFormInput

func setSelectedStickyItemIndex_1(selectedStickyItemIndex):
    self.selectedStickyItemIndex_pRTSFormInput = selectedStickyItemIndex

func getHashtable_0():
    return self.hashtable_pRTSFormInput

