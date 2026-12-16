# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name HumanRTSPlayerGameInput
extends RTSPlayerGameInput

const jinterfaces_HumanRTSPlayerGameInput = " BaseMotionGestureEventListener "
const jclassname_HumanRTSPlayerGameInput = "org.allbinary.game.input.HumanRTSPlayerGameInput"
var isDragging_pHumanRTSPlayerGameInput = false
var gameStateFactory = null
var rectangleCollisionUtil_pHumanRTSPlayerGameInput = null
var touchMotionGestureFactory_pHumanRTSPlayerGameInput = null
var PRESSED_pHumanRTSPlayerGameInput = null
var RELEASED_pHumanRTSPlayerGameInput = null
var touchButtonsBuilderFactory_pHumanRTSPlayerGameInput = null
var notYoursGameNotificationEvent_pHumanRTSPlayerGameInput = null
var selectedRtsLayer_pHumanRTSPlayerGameInput = null
var startPoint_pHumanRTSPlayerGameInput = null
var endPoint_pHumanRTSPlayerGameInput = null
var POSSIBLE = "Possible: "
var AT = "At: "
var METHOD = "makeSelection"
var ADDING = "Adding: "
var SPACE = null
var multiSelectPaintable_pHumanRTSPlayerGameInput = null

func jfields_HumanRTSPlayerGameInput():
    self.gameStateFactory = GameStateFactory.getInstance_0()
    self.rectangleCollisionUtil_pHumanRTSPlayerGameInput = RectangleCollisionUtil.getInstance_0()
    self.touchMotionGestureFactory_pHumanRTSPlayerGameInput = TouchMotionGestureFactory.getInstance_0()
    self.PRESSED_pHumanRTSPlayerGameInput = self.touchMotionGestureFactory_pHumanRTSPlayerGameInput.PRESSED
    self.RELEASED_pHumanRTSPlayerGameInput = self.touchMotionGestureFactory_pHumanRTSPlayerGameInput.RELEASED
    self.selectedRtsLayer_pHumanRTSPlayerGameInput = CollidableDestroyableDamageableLayer.getNullInstance_0()
    self.startPoint_pHumanRTSPlayerGameInput = PointFactory.getInstance_0().ZERO_ZERO
    self.endPoint_pHumanRTSPlayerGameInput = PointFactory.getInstance_0().ZERO_ZERO
    self.SPACE = CommonSeps.getInstance_0().SPACE
    self.multiSelectPaintable_pHumanRTSPlayerGameInput = MultiSelectPaintable.new().jinit_MultiSelectPaintable_0()
    return self

func jinit_HumanRTSPlayerGameInput_8(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface, touchButtonsBuilderFactory):
    super.jinit_RTSPlayerGameInput_7(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface)
    self.jfields_HumanRTSPlayerGameInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput = touchButtonsBuilderFactory
    var basicColorFactory = BasicColorFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.notYoursGameNotificationEvent_pHumanRTSPlayerGameInput = GameNotificationEvent.new().jinit_GameNotificationEvent_5(self, RTSGameStrings.getInstance_0().NOT_YOURS, SmallIntegerSingletonFactory.getInstance_0().getAt_1(2), basicColorFactory.PINK, BooleanFactory.getInstance_0().FALSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    BasicMotionGesturesHandler.getInstance_0().addListenerInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setAllBinaryGameLayerManager_1(allBinaryGameLayerManager):
    var geographicMapCompositeInterface = allBinaryGameLayerManager
    var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.notYoursGameNotificationEvent_pHumanRTSPlayerGameInput.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func processDraggingMotionInput_1(layerManager):
    var motionGestureEvent = getMotionGestureInputList_0().get_1((((int(getMotionGestureInputList_0().size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var motionGestureInput = motionGestureEvent.getMotionGesture_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var rtsFormInput = getSelectedRtsFormInput_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if J.jsame(motionGestureInput, self.PRESSED_pHumanRTSPlayerGameInput):
        var point = motionGestureEvent.getCurrentPoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if getRtsPlayerLayerInterface_0().getCurrentScrollSelectionForm_0().isInForm_1(point):
            self.isDragging_pHumanRTSPlayerGameInput = rtsFormInput.processSticky_4(getSelectedRtsLayer_0(), getRtsPlayerLayerInterface_0(), layerManager, point)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
    elif J.jsame(motionGestureInput, self.RELEASED_pHumanRTSPlayerGameInput):
        var point = motionGestureEvent.getCurrentPoint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if getRtsPlayerLayerInterface_0().getCurrentScrollSelectionForm_0().isInForm_1(point):
            rtsFormInput.processAtPoint_4(getSelectedRtsLayer_0(), getRtsPlayerLayerInterface_0(), layerManager, point)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        elif rtsFormInput.isStickyItemSelected_0():
            var previousRtsFormInput = rtsFormInput
            select_1(motionGestureEvent)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            getSelectedBuildingPlayerGameInput_0().selectAllPreselected_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            previousRtsFormInput.processAtPoint_4(getSelectedRtsLayer_0(), getRtsPlayerLayerInterface_0(), layerManager, point)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            getSelectedBuildingPlayerGameInput_0().deselectAllPreselected_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
        else:
            select_1(motionGestureEvent)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        rtsFormInput.setStickyItemSelected_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        rtsFormInput.setSelectedStickyItem_1(ABCustomItem.getNullInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return false
        rtsFormInput.setSelectedStickyItemIndex_1(J.jint(-1))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func makeSelection_0():
    var rtsLayerList = getRtsPlayerLayerInterface_0().getPlayerOwnedRTSLayers_0().rtsLayerList
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rectX1 = self.startPoint_pHumanRTSPlayerGameInput.getX_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rectY1 = self.startPoint_pHumanRTSPlayerGameInput.getY_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rectX2 = self.endPoint_pHumanRTSPlayerGameInput.getX_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rectY2 = self.endPoint_pHumanRTSPlayerGameInput.getY_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (rectX1 > rectX2):
        rectX2 = rectX1
        rectX1 = self.endPoint_pHumanRTSPlayerGameInput.getX_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (rectY1 > rectY2):
        rectY2 = rectY1
        rectY1 = self.endPoint_pHumanRTSPlayerGameInput.getY_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.AT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(rectX1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(rectY1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(rectX2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.append_1(self.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stringBuffer.appendint_1(rectY2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.METHOD)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rtsLayer = null
    if true:
        var index = (((int(rtsLayerList.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            rtsLayer = rtsLayerList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            var viewPosition = rtsLayer.getViewPosition_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(self.POSSIBLE)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(rtsLayer.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(self.SPACE)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(self.AT)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.appendint_1(((((int(viewPosition.getX_0() + rtsLayer.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.append_1(self.SPACE)
            if JThrowable.any_pending and JThrowable.pending != null: return
            stringBuffer.appendint_1(((((int(viewPosition.getY_0() + rtsLayer.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.METHOD)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if self.rectangleCollisionUtil_pHumanRTSPlayerGameInput.isInside_6(rectX1, rectY1, rectX2, rectY2, (((int(viewPosition.getX_0() + rtsLayer.getHalfWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(viewPosition.getY_0() + rtsLayer.getHalfHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.ADDING).append_1(rtsLayer.getName_0())), self, self.METHOD)
                if JThrowable.any_pending and JThrowable.pending != null: return
                rtsLayer.select_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                getSelectedBuildingPlayerGameInput_0().addSelectedRTSLayer_1(rtsLayer)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gameLayer = getSelectedBuildingPlayerGameInput_0().getLastSelectedRtsLayer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(gameLayer, CollidableDestroyableDamageableLayer.getNullInstance_0()):
        var lastRTSLayer = gameLayer
        if not J.jsame(lastRTSLayer.getScrollSelectionForm_0(), ScrollSelectionForm.getNullScrollSelectionForm_0()):
            updateForm_2(lastRTSLayer.getScrollSelectionForm_0(), lastRTSLayer.getRTSFormInput_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            setSelectedRtsLayer_1(lastRTSLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    updatePaintable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func processSelectionBoxMotionInput_1(layerManager):
    if true:
        var index = (((int(getMotionGestureInputList_0().size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            var motionGestureEvent = getMotionGestureInputList_0().get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var motionGestureInput = motionGestureEvent.getMotionGesture_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var point = motionGestureEvent.getCurrentPoint_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(motionGestureInput, self.touchMotionGestureFactory_pHumanRTSPlayerGameInput.PRESSED):
                self.startPoint_pHumanRTSPlayerGameInput = point
                self.endPoint_pHumanRTSPlayerGameInput = point
            elif J.jsame(motionGestureInput, self.touchMotionGestureFactory_pHumanRTSPlayerGameInput.RELEASED):
                self.endPoint_pHumanRTSPlayerGameInput = point
                makeSelection_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.startPoint_pHumanRTSPlayerGameInput = PointFactory.getInstance_0().ZERO_ZERO
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.endPoint_pHumanRTSPlayerGameInput = PointFactory.getInstance_0().ZERO_ZERO
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                self.endPoint_pHumanRTSPlayerGameInput = point
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processMotionInput_1(layerManager):
    if (getMotionGestureInputList_0().size_0() > 0):
        var endDrag = processDraggingMotionInput_1(layerManager)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not self.isDragging_pHumanRTSPlayerGameInput):
            processSelectionBoxMotionInput_1(layerManager)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        if endDrag:
            self.isDragging_pHumanRTSPlayerGameInput = false
    if JThrowable.any_pending and JThrowable.pending != null: return
    getMotionGestureInputList_0().clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setSelectedRtsFormInput_1(selectedRtsFormInput):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().START).append_1(StringUtil.getInstance_0().toString_1(selectedRtsFormInput))), self, "setSelectedRtsFormInput")
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.setSelectedRtsFormInput_1(selectedRtsFormInput)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setSelectedRtsLayer_1(CollidableDestroyableDamageableLayer.getNullInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateFormForLayer_1(rtsLayer):
    var scrollSelectionForm = rtsLayer.getScrollSelectionForm_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not J.jsame(scrollSelectionForm, ScrollSelectionForm.getNullScrollSelectionForm_0()) and J.jsame(getRtsPlayerLayerInterface_0().getGroupInterface_0()[0], rtsLayer.getGroupInterface_0()[0])):
        updateForm_2(scrollSelectionForm, rtsLayer.getRTSFormInput_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(CollidableDestroyableDamageableLayer.getNullInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        setSelectedRtsLayer_1(rtsLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1(getRtsPlayerLayerInterface_0().getBuildingScrollSelectionForm_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        setSelectedRtsFormInput_1(getRtsPlayerLayerInterface_0().getRTSFormInput_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(CollidableDestroyableDamageableLayer.getNullInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateForm_2(scrollSelectionForm, rtfFormInput):
    getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1(scrollSelectionForm)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setSelectedRtsFormInput_1(rtfFormInput)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setSelectedRTSLayer_2(rtSLayer, geographicMapCellPosition):
    if (not J.jsame(rtSLayer, CollidableDestroyableDamageableLayer.getNullInstance_0()) and not J.jsame(getRtsPlayerLayerInterface_0().getGroupInterface_0()[0], rtSLayer.getGroupInterface_0()[0])):
        getRtsPlayerLayerInterface_0().add_1(ErrorSound.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        GameNotificationEventHandler.getInstance_0().fireEvent_1(self.notYoursGameNotificationEvent_pHumanRTSPlayerGameInput)
        if JThrowable.any_pending and JThrowable.pending != null: return
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gameCanvas = getGameCanvas_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(rtSLayer, CollidableDestroyableDamageableLayer.getNullInstance_0()):
        getRtsPlayerLayerInterface_0().add_1(SelectBuildingSound.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        var rtsLayer = rtSLayer
        rtsLayer.select_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateFormForLayer_1(rtsLayer)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if J.jsame(gameCanvas.getGameState_0(), self.gameStateFactory.PLAYING_GAME_STATE):
            if rtsLayer.isSelfUpgradeable_0():
                gameCanvas.updateCurrentTouchInputFactory_1(RTSTouchButtonsBuilder.new().jinit_RTSTouchButtonsBuilder_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            else:
                gameCanvas.updateCurrentTouchInputFactory_1(NoBuildingSelectedTouchButtonsBuilder.new().jinit_NoBuildingSelectedTouchButtonsBuilder_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            var endLevelTouchButtonsBuilder = EndLevelTouchButtonsBuilder.new().jinit_EndLevelTouchButtonsBuilder_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (self.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput != null):
                endLevelTouchButtonsBuilder.add_1(self.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput.getInstance_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameCanvas.updateCurrentTouchInputFactory_1(endLevelTouchButtonsBuilder)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.logUtil.putF_3("Set Player Default Form", self, "setSelectedRTSLayer")
        if JThrowable.any_pending and JThrowable.pending != null: return
        getRtsPlayerLayerInterface_0().setCurrentScrollSelectionForm_1(getRtsPlayerLayerInterface_0().getBuildingScrollSelectionForm_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        setSelectedRtsFormInput_1(getRtsPlayerLayerInterface_0().getRTSFormInput_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(CollidableDestroyableDamageableLayer.getNullInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        if J.jsame(gameCanvas.getGameState_0(), self.gameStateFactory.PLAYING_GAME_STATE):
            gameCanvas.updateCurrentTouchInputFactory_1(NoBuildingSelectedTouchButtonsBuilder.new().jinit_NoBuildingSelectedTouchButtonsBuilder_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            var endLevelNoBuildingSelectedTouchButtonsBuilder = EndLevelNoBuildingSelectedTouchButtonsBuilder.new().jinit_EndLevelNoBuildingSelectedTouchButtonsBuilder_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (self.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput != null):
                endLevelNoBuildingSelectedTouchButtonsBuilder.add_1(self.touchButtonsBuilderFactory_pHumanRTSPlayerGameInput.getInstance_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameCanvas.updateCurrentTouchInputFactory_1(endLevelNoBuildingSelectedTouchButtonsBuilder)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    getSelectedRtsFormInput_0().setSelectedGeographicCellPosition_1(geographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getSelectedBuildingPlayerGameInput_0().setSelectedRTSLayer_1(rtSLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    updatePaintable_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func updatePaintable_0():
    var list = getSelectedBuildingPlayerGameInput_0().getSelectedBasicArrayList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (list.size_0() > 1):
        var geographicMapCompositeInterface = getGameCanvas_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0]
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.multiSelectPaintable_pHumanRTSPlayerGameInput.setBasicColorP_1(geographicMapInterface.getForegroundBasicColor_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.multiSelectPaintable_pHumanRTSPlayerGameInput.update_1(list)
        if JThrowable.any_pending and JThrowable.pending != null: return
        getRTSLayerInfoPaintable_0().updateRTSLayerInfoSelection_1(self.multiSelectPaintable_pHumanRTSPlayerGameInput)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (list.size_0() == 1):
        var rtsLayer = list.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: return
        getRTSLayerInfoPaintable_0().updateRTSLayerInfoSelection_1(rtsLayer.createHudPaintable_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        getRTSLayerInfoPaintable_0().updateRTSLayerInfoInit_1(NullInitUpdatePaintable.getInstance_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    super.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not J.jsame(self.startPoint_pHumanRTSPlayerGameInput, PointFactory.getInstance_0().ZERO_ZERO) and not J.jsame(self.endPoint_pHumanRTSPlayerGameInput, PointFactory.getInstance_0().ZERO_ZERO)):
        graphics.setColor_1(J.d_intValue_0(BasicColorFactory.getInstance_0().RED))
        if JThrowable.any_pending and JThrowable.pending != null: return
        var rectX1 = self.startPoint_pHumanRTSPlayerGameInput.getX_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var rectY1 = self.startPoint_pHumanRTSPlayerGameInput.getY_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var rectX2 = self.endPoint_pHumanRTSPlayerGameInput.getX_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var rectY2 = self.endPoint_pHumanRTSPlayerGameInput.getY_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (rectX1 > rectX2):
            rectX2 = rectX1
            rectX1 = self.endPoint_pHumanRTSPlayerGameInput.getX_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (rectY1 > rectY2):
            rectY2 = rectY1
            rectY1 = self.endPoint_pHumanRTSPlayerGameInput.getY_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        graphics.drawRect_4(rectX1, rectY1, (((int(rectX2 - rectX1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(rectY2 - rectY1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onMotionGestureEvent_1(motionGestureEvent):
    getMotionGestureInputList_0().add_1(motionGestureEvent)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onScrolledMotionGestureEvent_1(motionGestureEvent):
    pass

func getSelectedRtsLayer_0():
    return self.selectedRtsLayer_pHumanRTSPlayerGameInput

func setSelectedRtsLayer_1(selectedRtsLayer):
    self.selectedRtsLayer_pHumanRTSPlayerGameInput = selectedRtsLayer

