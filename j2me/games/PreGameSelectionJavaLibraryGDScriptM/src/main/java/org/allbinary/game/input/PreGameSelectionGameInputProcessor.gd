# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name PreGameSelectionGameInputProcessor
extends Processor

const jinterfaces_PreGameSelectionGameInputProcessor = " GameInputProcessorInterface PlayerGameInputCompositeInterface "
const jclassname_PreGameSelectionGameInputProcessor = "org.allbinary.game.input.PreGameSelectionGameInputProcessor"
var logUtil = null
var gameCanvas = null
var preGameSelectorPaintable = null
var inputTimeHelper = null
var nextGameState = null
var playerGameInput = null
var lockedIndex = 0
var abRunnable = null

func jfields_PreGameSelectionGameInputProcessor():
    self.logUtil = LogUtil.getInstance_0()
    self.inputTimeHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(650)
    self.abRunnable = PreGameSelectionRunnable.jnew(self).jinit_PreGameSelectionRunnable_1(self)
    return self

func jinit_PreGameSelectionGameInputProcessor_4(gameCanvas, preGameSelectorPaintable, nextGameState, lockedIndex):
    super.jinit_Processor_0()
    self.jfields_PreGameSelectionGameInputProcessor()
    self.gameCanvas = gameCanvas
    self.preGameSelectorPaintable = preGameSelectorPaintable
    self.nextGameState = nextGameState
    self.playerGameInput = GameInputProcessorComposite.new().jinit_GameInputProcessorComposite_2("Pre Game Selection", self)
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
                    getPreGameSelectorPaintable_0().getPreGameSelectionForm_0().processInputKey_1(key)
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
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    list.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getPreGameSelectorPaintable_0():
    return self.preGameSelectorPaintable

func processInput_1(layerManager):
    pass

func initInputProcessors_0():
    pass

func getName_0():
    return toString_0()

func getPlayerGameInput_0():
    return self.playerGameInput
class PreGameSelectionRunnable extends ABRunnable:
    const jinterfaces_PreGameSelectionRunnable = " "
    const jclassname_PreGameSelectionRunnable = "org.allbinary.game.input.PreGameSelectionRunnable"
    var jouter = null
    static func jnew(o):
        var r = PreGameSelectionRunnable.new()
        r.jouter = o
        return r
    var inputProcessor = null
    
    func jfields_PreGameSelectionRunnable():
        return self
    
    func jinit_PreGameSelectionRunnable_1(inputProcessor):
        super.jinit_ABRunnable_0()
        self.jfields_PreGameSelectionRunnable()
        self.inputProcessor = inputProcessor
        return self
    
    func run_0():
        while true:
            setRunning_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            SecondaryPlayerQueueFactory.getInstance_0().add_1(SelectSound.getInstance_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.inputProcessor.gameCanvas.setGameState_1(self.inputProcessor.nextGameState)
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

