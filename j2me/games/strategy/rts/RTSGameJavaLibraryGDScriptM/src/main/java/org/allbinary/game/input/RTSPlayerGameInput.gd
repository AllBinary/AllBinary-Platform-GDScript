# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name RTSPlayerGameInput
extends PlayerGameInput

const jinterfaces_RTSPlayerGameInput = " "
const jclassname_RTSPlayerGameInput = "org.allbinary.game.input.RTSPlayerGameInput"
var inputProcessorArray = null
var removeInputProcessorArray = null
var inputList = null
var isSingleKeyProcessing = false
var gameCanvas = null
var motionGestureInputList = null
var scrollPlayerGameInput = null
var selectedRTSLayerPlayerGameInput = null
var towerInfoPaintable = null
var rtsPlayerLayerInterface = null
var layerPositionFinderInterface = null
var selectedRtsFormInput = null

func jfields_RTSPlayerGameInput():
    self.inputProcessorArray = J.jnewarray(InputFactory.getInstance_0().MAX, null)
    self.removeInputProcessorArray = J.jnewarray(InputFactory.getInstance_0().MAX, null)
    self.isSingleKeyProcessing = (Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().SINGLE_KEY_REPEAT_PRESS) or Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().SINGLE_KEY_PRESS))
    self.motionGestureInputList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    self.selectedRtsFormInput = NullRTSFormInputFactory.getInstance_0()
    return self

func jinit_RTSPlayerGameInput_7(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface):
    super.jinit_PlayerGameInput_3(inputList, BasicArrayListD.new().jinit_BasicArrayListD_0(), playerInputId)
    self.jfields_RTSPlayerGameInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initInputProcessors_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gameCanvas = gameCanvas
    self.inputList = inputList
    self.towerInfoPaintable = towerInfoPaintable
    self.rtsPlayerLayerInterface = rtsPlayerLayerInterface
    self.selectedRTSLayerPlayerGameInput = SelectedRTSLayersPlayerGameInput.new().jinit_SelectedRTSLayersPlayerGameInput_5(getRTSLayerInfoPaintable_0(), getRtsPlayerLayerInterface_0(), self.inputList, playerInputId, selectRTSLayerVisitorFactoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if not J.jsame(self.rtsPlayerLayerInterface, NullRTSLayer.NULL_RTS_LAYER):
        setSelectedRtsFormInput_1(self.rtsPlayerLayerInterface.getRTSFormInput_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var geographicMapCompositeInterface = self.gameCanvas.getLayerManager_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.scrollPlayerGameInput = ScrollMapPlayerGameInput.new().jinit_ScrollMapPlayerGameInput_3(geographicMapInterface, self.inputList, playerInputId)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.layerPositionFinderInterface = layerPositionFinderInterface
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    self.selectedRTSLayerPlayerGameInput.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(self.selectedRtsFormInput, NullRTSFormInputFactory.getInstance_0()):
        self.selectedRtsFormInput.setAllBinaryGameLayerManager_1(allBinaryGameLayerManager)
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
    self.rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0().processInputKey_1(Canvas.jget_LEFT())
    if JThrowable.any_pending and JThrowable.pending != null: return

func right_0():
    self.rtsPlayerLayerInterface.getCurrentScrollSelectionForm_0().processInputKey_1(Canvas.jget_RIGHT())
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
        var size = self.inputList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var key = 0
        if true:
            var index = 0
            while (index < size):
                var gameKeyEvent = self.inputList.get_1(index)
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
    var geographicMapCompositeInterface = self.gameCanvas.getLayerManager_0()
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
    if not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION):
        SecondaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        var layer = self.layerPositionFinderInterface.getLayerInterface_1(geographicMapCellPosition)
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
    var geographicMapCompositeInterface = self.gameCanvas.getLayerManager_0()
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
    elif not J.jsame(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION):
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
    return self.selectedRTSLayerPlayerGameInput

func getSelectedRtsFormInput_0():
    return self.selectedRtsFormInput

func setSelectedRtsFormInput_1(selectedRtsFormInput):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("RTSFormInput: ").append_1(StringUtil.getInstance_0().toString_1(selectedRtsFormInput))), self, "setSelectedRtsFormInput")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.selectedRtsFormInput = selectedRtsFormInput

func getRtsPlayerLayerInterface_0():
    return self.rtsPlayerLayerInterface

func getRTSLayerInfoPaintable_0():
    return self.towerInfoPaintable

func getMotionGestureInputList_0():
    return self.motionGestureInputList

func getGameCanvas_0():
    return self.gameCanvas

func isIsSingleKeyProcessing_0():
    return self.isSingleKeyProcessing

func getScrollPlayerGameInput_0():
    return self.scrollPlayerGameInput

