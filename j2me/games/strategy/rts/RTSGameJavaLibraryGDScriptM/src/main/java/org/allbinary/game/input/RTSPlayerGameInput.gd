# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name RTSPlayerGameInput
extends PlayerGameInput

const jinterfaces_RTSPlayerGameInput = " "
const jclassname_RTSPlayerGameInput = "org.allbinary.game.input.RTSPlayerGameInput"
var inputProcessorArray = null
var removeInputProcessorArray = null
var inputList_pRTSPlayerGameInput = null
var isSingleKeyProcessing_pRTSPlayerGameInput = false
var gameCanvas_pRTSPlayerGameInput = null
var motionGestureInputList_pRTSPlayerGameInput = null
var scrollPlayerGameInput_pRTSPlayerGameInput = null
var selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput = null
var towerInfoPaintable_pRTSPlayerGameInput = null
var rtsPlayerLayerInterface_pRTSPlayerGameInput = null
var layerPositionFinderInterface_pRTSPlayerGameInput = null
var selectedRtsFormInput_pRTSPlayerGameInput = null

func jfields_RTSPlayerGameInput():
    self.inputProcessorArray = J.jnewarray(InputFactory.getInstance_0().MAX, null)
    self.removeInputProcessorArray = J.jnewarray(InputFactory.getInstance_0().MAX, null)
    self.isSingleKeyProcessing_pRTSPlayerGameInput = (Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().SINGLE_KEY_REPEAT_PRESS) or Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().SINGLE_KEY_PRESS))
    self.motionGestureInputList_pRTSPlayerGameInput = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.selectedRtsFormInput_pRTSPlayerGameInput = NullRTSFormInputFactory.getInstance_0()
    return self

func jinit_RTSPlayerGameInput_7(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface):
    super.jinit_PlayerGameInput_3(inputList, BasicArrayListD.new().jinit_BasicArrayListD_0(), playerInputId)
    self.jfields_RTSPlayerGameInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initInputProcessors_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gameCanvas_pRTSPlayerGameInput = gameCanvas
    self.inputList_pRTSPlayerGameInput = inputList
    self.towerInfoPaintable_pRTSPlayerGameInput = towerInfoPaintable
    self.rtsPlayerLayerInterface_pRTSPlayerGameInput = rtsPlayerLayerInterface
    self.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput = SelectedRTSLayersPlayerGameInput.new().jinit_SelectedRTSLayersPlayerGameInput_5(getRTSLayerInfoPaintable_0(), getRtsPlayerLayerInterface_0(), self.inputList_pRTSPlayerGameInput, playerInputId, selectRTSLayerVisitorFactoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if not J.jsame(self.rtsPlayerLayerInterface_pRTSPlayerGameInput, NullRTSLayer.jget_NULL_RTS_LAYER()):
        setSelectedRtsFormInput_1(self.rtsPlayerLayerInterface_pRTSPlayerGameInput.getRTSFormInput_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var geographicMapCompositeInterface = self.gameCanvas_pRTSPlayerGameInput.getLayerManager_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.scrollPlayerGameInput_pRTSPlayerGameInput = ScrollMapPlayerGameInput.new().jinit_ScrollMapPlayerGameInput_3(geographicMapInterface, self.inputList_pRTSPlayerGameInput, playerInputId)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.layerPositionFinderInterface_pRTSPlayerGameInput = layerPositionFinderInterface
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    self.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(self.selectedRtsFormInput_pRTSPlayerGameInput, NullRTSFormInputFactory.getInstance_0()):
        self.selectedRtsFormInput_pRTSPlayerGameInput.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onDisplayChangeEvent_1(displayChangeEvent):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "onDisplayChangeEvent")
        if JThrowable.any_pending and JThrowable.pending != null: break
        getRTSLayerInfoPaintable_0().update_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "onDisplayChangeEvent", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func left_0():
    self.rtsPlayerLayerInterface_pRTSPlayerGameInput.getCurrentScrollSelectionForm_0().processInputKey_1(Canvas.jget_LEFT())
    if JThrowable.any_pending and JThrowable.pending != null: return

func right_0():
    self.rtsPlayerLayerInterface_pRTSPlayerGameInput.getCurrentScrollSelectionForm_0().processInputKey_1(Canvas.jget_RIGHT())
    if JThrowable.any_pending and JThrowable.pending != null: return

func initInputProcessors_0():
    self.inputProcessorArray[Canvas.jget_LEFT()] = RTSPlayerLeftGameInputProcessor.new().jinit_RTSPlayerLeftGameInputProcessor_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputProcessorArray[Canvas.jget_KEY_NUM0()] = self.inputProcessorArray[Canvas.jget_LEFT()]
    self.inputProcessorArray[Canvas.jget_RIGHT()] = RTSPlayerRightGameInputProcessor.new().jinit_RTSPlayerRightGameInputProcessor_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputProcessorArray[Canvas.jget_KEY_POUND()] = self.inputProcessorArray[Canvas.jget_RIGHT()]
    self.removeInputProcessorArray[Canvas.jget_KEY_NUM1()] = RTSPlayerFireGameInputProcessor.new().jinit_RTSPlayerFireGameInputProcessor_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.removeInputProcessorArray[Canvas.jget_KEY_NUM3()] = self.removeInputProcessorArray[Canvas.jget_KEY_NUM1()]
    self.removeInputProcessorArray[Canvas.jget_KEY_NUM3()] = self.removeInputProcessorArray[Canvas.jget_KEY_NUM1()]
    self.removeInputProcessorArray[Canvas.jget_LEFT()] = self.removeInputProcessorArray[Canvas.jget_KEY_NUM1()]
    self.removeInputProcessorArray[Canvas.jget_RIGHT()] = self.removeInputProcessorArray[Canvas.jget_KEY_NUM1()]
    self.removeInputProcessorArray[Canvas.jget_KEY_NUM0()] = self.removeInputProcessorArray[Canvas.jget_KEY_NUM1()]
    self.removeInputProcessorArray[Canvas.jget_KEY_POUND()] = self.removeInputProcessorArray[Canvas.jget_KEY_NUM1()]
    GameInputProcessorUtil.init_1(self.inputProcessorArray)
    if JThrowable.any_pending and JThrowable.pending != null: return
    GameInputProcessorUtil.init_1(self.removeInputProcessorArray)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processInput_1(layerManager):
    while true:
        processMotionInput_1(layerManager)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = self.inputList_pRTSPlayerGameInput.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var key = 0
        if true:
            var index = 0
            while (index < size):
                var gameKeyEvent = self.inputList_pRTSPlayerGameInput.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                key = gameKeyEvent.getKey_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                getScrollPlayerGameInput_0().processInputKey_1(key)
                if JThrowable.any_pending and JThrowable.pending != null: break
                getSelectedBuildingPlayerGameInput_0().processInputKey_1(key)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.inputProcessorArray[key].processEvent_2(layerManager, gameKeyEvent)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.removeInputProcessorArray[key].processEvent_2(layerManager, gameKeyEvent)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if isIsSingleKeyProcessing_0():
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

func processMotionInput_1(layerManager):
    pass

func select_1(motionGestureEvent):
    var point = motionGestureEvent.getCurrentPoint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCompositeInterface = self.gameCanvas_pRTSPlayerGameInput.getLayerManager_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    var allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var x = (((int(point.getX_0() + allBinaryTiledLayer.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var y = (((int(point.getY_0() + allBinaryTiledLayer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
        SecondaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        var layer = self.layerPositionFinderInterface_pRTSPlayerGameInput.getLayerInterface_1(geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if J.jsame(layer, AllBinaryLayer.jget_NULL_ALLBINARY_LAYER()):
            layer = CollidableDestroyableDamageableLayer.getNullInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY_2(layer.getXP_0(), layer.getYP_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var foundRTSLayer = layer
        setSelectedRTSLayer_2(foundRTSLayer, geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        var commonLabels = CommonLabels.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Off Of Map -").append_1(commonLabels.WIDTH_LABEL).appendint_1(allBinaryTiledLayer.getWidth_0()).append_1(commonLabels.HEIGHT_LABEL).appendint_1(allBinaryTiledLayer.getHeight_0())), self, "select")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setSelectedRTSLayer_2(rtsLayer, geographicMapCellPosition):
    getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(rtsLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    var geographicMapCellPosition = getSelectedRtsFormInput_0().getSelectedGeographicCellPosition_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCompositeInterface = self.gameCanvas_pRTSPlayerGameInput.getLayerManager_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    var allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    graphics.setColor_1(J.d_intValue_0(BasicColorFactory.getInstance_0().GREEN))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var list = getSelectedBuildingPlayerGameInput_0().getPaintSelectedRTSLayersList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var width = 0
    var height = 0
    if (list.size_0() > 0):
        if true:
            var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            while (index >= 0):
                var rtsLayer = list.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return
                width = rtsLayer.getWidth_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                height = rtsLayer.getHeight_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                graphics.drawRect_4((((int(rtsLayer.getXP_0() - allBinaryTiledLayer.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(rtsLayer.getYP_0() - allBinaryTiledLayer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, height)
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index - 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jget_NULL_GEOGRAPHIC_MAP_CELL_POSITION()):
        var point = geographicMapCellPosition.getPoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        width = allBinaryTiledLayer.getCellWidth_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        height = allBinaryTiledLayer.getCellHeight_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        graphics.drawRect_4((((int(point.getX_0() - allBinaryTiledLayer.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(point.getY_0() - allBinaryTiledLayer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), width, height)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updatePaintable_0():
    pass

func getSelectedBuildingPlayerGameInput_0():
    return self.selectedRTSLayerPlayerGameInput_pRTSPlayerGameInput

func getSelectedRtsFormInput_0():
    return self.selectedRtsFormInput_pRTSPlayerGameInput

func setSelectedRtsFormInput_1(selectedRtsFormInput):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("RTSFormInput: ").append_1(StringUtil.getInstance_0().toString_1(selectedRtsFormInput))), self, "setSelectedRtsFormInput")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.selectedRtsFormInput_pRTSPlayerGameInput = selectedRtsFormInput

func getRtsPlayerLayerInterface_0():
    return self.rtsPlayerLayerInterface_pRTSPlayerGameInput

func getRTSLayerInfoPaintable_0():
    return self.towerInfoPaintable_pRTSPlayerGameInput

func getMotionGestureInputList_0():
    return self.motionGestureInputList_pRTSPlayerGameInput

func getGameCanvas_0():
    return self.gameCanvas_pRTSPlayerGameInput

func isIsSingleKeyProcessing_0():
    return self.isSingleKeyProcessing_pRTSPlayerGameInput

func getScrollPlayerGameInput_0():
    return self.scrollPlayerGameInput_pRTSPlayerGameInput

