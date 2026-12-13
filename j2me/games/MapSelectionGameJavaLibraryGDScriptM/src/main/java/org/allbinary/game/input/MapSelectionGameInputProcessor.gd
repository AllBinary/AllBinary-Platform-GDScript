# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name MapSelectionGameInputProcessor
extends Processor

const jinterfaces_MapSelectionGameInputProcessor = " GameInputProcessorInterface PlayerGameInputCompositeInterface "
const jclassname_MapSelectionGameInputProcessor = "org.allbinary.game.input.MapSelectionGameInputProcessor"
var logUtil = null
var gameCanvas = null
var raceTrackGeographicMapInterfaceFactoryInterface = null
var preGameSelectorPaintable = null
var inputTimeHelper = null
var playerGameInput = null
var lockedIndex = 0
var abRunnable = null

func jfields_MapSelectionGameInputProcessor():
    self.logUtil = LogUtil.getInstance_0()
    self.inputTimeHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(650)
    self.abRunnable = MapSelectionRunnable.jnew(self).jinit_MapSelectionRunnable_1(self)
    return self

func jinit_MapSelectionGameInputProcessor_4(gameCanvas, raceTrackGeographicMapInterfaceFactoryInterface, mapSelectorPaintable, lockedIndex):
    super.jinit_Processor_0()
    self.jfields_MapSelectionGameInputProcessor()
    self.gameCanvas = gameCanvas
    self.raceTrackGeographicMapInterfaceFactoryInterface = raceTrackGeographicMapInterfaceFactoryInterface
    self.preGameSelectorPaintable = mapSelectorPaintable
    self.playerGameInput = GameInputProcessorComposite.new().jinit_GameInputProcessorComposite_2("Map Selection", self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.lockedIndex = lockedIndex
    return self

func process_0():
    getPlayerGameInput_0().update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func onInput_1(list):
    var size = list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var anyType = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var key = GameKeyEventUtil.getKey_1(anyType)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if ((((key == Canvas.jget_LEFT()) or (key == Canvas.jget_RIGHT())) or (key == Canvas.jget_UP())) or (key == Canvas.jget_DOWN())):
                if self.inputTimeHelper.isTimeTNT_0():
                    SecondaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    self.preGameSelectorPaintable.getPreGameSelectionForm_0().processInputKey_1(key)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    break
                if JThrowable.any_pending and JThrowable.pending != null: return
            elif (key == Canvas.jget_KEY_NUM0()):
                var selectedIndex = self.preGameSelectorPaintable.getPreGameSelectionForm_0().getSelectedIndex_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                if ((selectedIndex < self.lockedIndex) or (not LockedUtil.getInstance_0().isLocked_0())):
                    if (not self.abRunnable.isRunning_0()):
                        self.abRunnable.setRunning_1(true)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                        ThreadObjectUtil.getInstance_0().processThread_1(self.abRunnable)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    break
                else:
                    LockedFeatureNotificationUtil.getInstance_0().fire_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            list.clear_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processInput_1(layerManager):
    pass

func initInputProcessors_0():
    pass

func getName_0():
    return toString_0()

func getPlayerGameInput_0():
    return self.playerGameInput
class MapSelectionRunnable extends ABRunnable:
    const jinterfaces_MapSelectionRunnable = " "
    const jclassname_MapSelectionRunnable = "org.allbinary.game.input.MapSelectionRunnable"
    var jouter = null
    static func jnew(o):
        var r = MapSelectionRunnable.new()
        r.jouter = o
        return r
    var inputProcessor = null
    
    func jfields_MapSelectionRunnable():
        return self
    
    func jinit_MapSelectionRunnable_1(inputProcessor):
        super.jinit_ABRunnable_0()
        self.jfields_MapSelectionRunnable()
        self.inputProcessor = inputProcessor
        return self
    
    func run_0():
        while true:
            setRunning_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            SecondaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            var track = (((int(self.inputProcessor.preGameSelectorPaintable.getPreGameSelectionForm_0().getSelectedIndex_0() + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var wave = self.inputProcessor.raceTrackGeographicMapInterfaceFactoryInterface.getFirstWaveWithTrack_1(track)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.inputProcessor.gameCanvas.getLayerManager_0().getGameInfo_0().setCurrentLevel_1(wave)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.inputProcessor.gameCanvas.buildGameInit_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: break
            GameKeyEventHandler.getInstance_0().removeListener_1(self.inputProcessor.getPlayerGameInput_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            setRunning_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            setRunning_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var logUtil = LogUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

