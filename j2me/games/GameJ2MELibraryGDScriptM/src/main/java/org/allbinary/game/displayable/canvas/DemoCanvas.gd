# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas
class_name DemoCanvas
extends RunnableCanvas

const jinterfaces_DemoCanvas = " GameCanvasRunnableInterface MenuListener DisplayChangeEventListener DemoPaintableInterface "
const jclassname_DemoCanvas = "org.allbinary.game.displayable.canvas.DemoCanvas"
var basicColorFactory = null
var myCommandsFactory = null
var gameAdStateFactory = null
var gameInputStrings = null
var gameStateFactory = null
var threadFactoryUtil = null
var formUtil = null
var fullscreenPaintable = null
var basicGameDemoPaintable = null
var specialAnimationInterface = null
var paintedSpecialAnimationInterface = null
var fullScreenUtil = null
var gameCanvas = null
var highScoresHelper = null
var realHighScoresPaintable = null
var highScoresPaintable = null
var state = 0
var canvasThread = null
var timeDelayHelper = null
var basicColor = null
var abeClientInformation = null
var highScoresFactoryInterface = null
var menuInputProcessor = null
var menuForm = null
var gameInitializationInterfaceFactoryInterface = null
var initialized = false
var demoGameRunnable = null
var defaultPaintableInterface = null
var paintableInterface = null
var overlayPaintable = null
var progressPaintable = null
var tempWait = 0
var inputToGameKeyMapping = null
var gameRunnable = null
var isSingleKeyRepeatableProcessing = false
var NONE = null
var gameKeyEventFactory = null
var lastKeyNotMapped = J.jint(-1)
var SET_STATE = "setState"
var baseGameStatistics = null
static var id = 0
static func jget_id():
    return id
static func jset_id(value):
    id = value
    return value
static var BOT_GAME_STATS = "Bot Game Statistics: "
static func jget_BOT_GAME_STATS():
    return BOT_GAME_STATS
static func jset_BOT_GAME_STATS(value):
    BOT_GAME_STATS = value
    return value
static var TYPE_DemoCanvas = 3
static func jget_TYPE():
    return TYPE_DemoCanvas
static func jset_TYPE(value):
    TYPE_DemoCanvas = value
    return value

func jfields_DemoCanvas():
    self.basicColorFactory = BasicColorFactory.getInstance_0()
    self.myCommandsFactory = MyCommandsFactory.getInstance_0()
    self.gameAdStateFactory = GameAdStateFactory.getInstance_0()
    self.gameInputStrings = GameInputStrings.getInstance_0()
    self.gameStateFactory = GameStateFactory.getInstance_0()
    self.threadFactoryUtil = ThreadFactoryUtil.getInstance_0()
    self.formUtil = FormUtil.getInstance_0()
    self.fullscreenPaintable = FullScreenPaintableFactory.getInstance_0().paintable
    self.basicGameDemoPaintable = StatePaintableFactory.getInstance_0()
    self.specialAnimationInterface = SpecialAnimation.getInstance_0()
    self.paintedSpecialAnimationInterface = SpecialAnimation.getInstance_0()
    self.fullScreenUtil = FullScreenUtil.getInstance_0()
    self.gameCanvas = NullGameCanvas.getInstance_0()
    self.highScoresHelper = HighScoresHelper.new().jinit_HighScoresHelper_0()
    self.realHighScoresPaintable = HighScoresPaintable.new().jinit_HighScoresPaintable_0()
    self.highScoresPaintable = NullPaintable.getInstance_0()
    self.canvasThread = NullThread.jget_NULL_THREAD()
    self.timeDelayHelper = TimeDelayHelper.new().jinit_TimeDelayHelper_1(6000)
    self.basicColor = self.basicColorFactory.RED
    self.menuInputProcessor = NoMenuInputProcessor.getInstance_0()
    self.menuForm = ScrollSelectionForm.getNullScrollSelectionForm_0()
    self.defaultPaintableInterface = NullPaintable.getInstance_0()
    self.paintableInterface = NullPaintable.getInstance_0()
    self.progressPaintable = ProgressCanvasFactory.getLazyInstance_0()
    self.tempWait = NullWaitGameRunnable.getInstance_0().WAIT
    self.inputToGameKeyMapping = PlatformInputMappingFactory.getInstance_0().getPersistentInputMappingInstance_0().getInputMapping_0()
    self.gameRunnable = NullWaitGameRunnable.getInstance_0()
    self.isSingleKeyRepeatableProcessing = Features.getInstance_0().isFeature_1(InputFeatureFactory.getInstance_0().SINGLE_KEY_REPEAT_PRESS)
    self.NONE = GameKeyFactory.getInstance_0().NONE
    self.gameKeyEventFactory = GameKeyEventFactory.getInstance_0()
    self.baseGameStatistics = GameStatisticsFactory.getInstance_0()
    return self

func jinit_DemoCanvas_7(abeClientInformation, commandListener, highScoresFactoryInterface, paintable, overlayPaintable, gameInitializationInterfaceFactoryInterface, isContinue):
    super.jinit_RunnableCanvas_3(commandListener, CurrentDisplayableFactory.getInstance_0().DEFAULT_CHILD_NAME_LIST, true)
    self.jfields_DemoCanvas()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.abeClientInformation = abeClientInformation
    setWait_1(NullWaitGameRunnable.getInstance_0().WAIT)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gameInitializationInterfaceFactoryInterface = gameInitializationInterfaceFactoryInterface
    GameInitializationUtil.getInstance_0().initDemo_3(abeClientInformation, self, gameInitializationInterfaceFactoryInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    ResizableListenerHandler.getInstance_0().fireEvent_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.overlayPaintable = overlayPaintable
    self.highScoresFactoryInterface = highScoresFactoryInterface
    setDefaultPaintableInterface_1(paintable)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setPaintableInterface_1(getDefaultPaintableInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if isContinue:
        addCommand_1(GameCommandsFactory.getInstance_0().CONTINUE_COMMAND)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if ChangedGameFeatureListener.getInstance_0().isChangedFeature_1(GameFeatureFactory.getInstance_0().SOUND):
        mediaInit_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.demoGameRunnable = DemoGameStartupRunnable.new().jinit_DemoGameStartupRunnable_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    DisplayChangeEventHandler.getInstance_0().addListenerInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func onEvent_1(eventObject):
    ForcedLogUtil.log_2(EventStrings.getInstance_0().PERFORMANCE_MESSAGE, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onDisplayChangeEvent_1(displayChangeEvent):
    while true:
        self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.commonLabels.START_LABEL).append_1(J.d_toString_0(self.displayInfo))), self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var scrollSelectionForm = getMenuForm_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (scrollSelectionForm != null):
            var formType = FormTypeFactory.getInstance_0().getFormType_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var rectangle = self.formUtil.createFormRectangle_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            scrollSelectionForm.init_2(rectangle, formType)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.overlayPaintable.init_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getCustomCommands_0():
    var gameCommandsFactory = GameCommandsFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J2MEUtil.isHTML_0():
        var commandArray = [gameCommandsFactory.START_COMMAND, HighScoreCommands.getInstance_0().DISPLAY, GameInputMappingCanvas.jget_DISPLAY(), gameCommandsFactory.DISPLAY_ABOUT]
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return commandArray
    else:
        var commandList = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        commandList.add_1(gameCommandsFactory.START_COMMAND)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var inApplicationPurchaseFactory = InApplicationPurchaseFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if inApplicationPurchaseFactory.isEnabled_0():
            var list = LockableFeatureFactory.getInstance_0().getList_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if ((list.size_0() > 0) and (not inApplicationPurchaseFactory.isPurchased_1(list.get_1(0)))):
                commandList.add_1(gameCommandsFactory.BUY_COMMAND)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        commandList.add_1(HighScoreCommands.getInstance_0().DISPLAY)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        while true:
            var isOverScan = OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0().isOverScan_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if SWTUtil.jget_isSWT():
                commandList.add_1(GameInputMappingCanvas.jget_DISPLAY())
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (not isOverScan):
                commandList.add_1(gameCommandsFactory.DISPLAY_OPTIONS)
                if JThrowable.any_pending and JThrowable.pending != null: break
                commandList.add_1(gameCommandsFactory.DISPLAY_LOAD_FORM)
                if JThrowable.any_pending and JThrowable.pending != null: break
                commandList.add_1(GameInputMappingCanvas.jget_DISPLAY())
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        commandList.add_1(gameCommandsFactory.DISPLAY_ABOUT)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var commandArray = commandList.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return commandArray
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func initCommands_1(cmdListener):
    removeAllCommands_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commandArray = getCustomCommands_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(commandArray)
    if true:
        var index = 0
        while (index < size):
            addCommand_1(commandArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    CustomGameMenuUtil.add_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setCommandListener_1(cmdListener)
    if JThrowable.any_pending and JThrowable.pending != null: return

func initPostPaint_0():
    pass

func mediaInit_0():
    AllBinaryMediaManager.init_1(EarlySoundsFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func itemStateChanged_1(item):
    ForcedLogUtil.log_2(self.commonStrings.NOT_IMPLEMENTED, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func initMenu_0():
    close_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commandTextItemArrayFactory = DemoLimitedCommandTextItemArrayFactory.getInstance_0().getCommandTextItemArrayFactory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var items = commandTextItemArrayFactory.getInstance_3(getCommandStack_0(), self.basicColorFactory.BLACK, self.basicColorFactory.WHITE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var formType = FormTypeFactory.getInstance_0().getFormType_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rectangle = self.formUtil.createFormRectangle_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.commonLabels.START_LABEL).append_1(J.d_toString_0(self.displayInfo))), self, "initMenu")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var scrollSelectionForm = CommandCurrentSelectionFormFactory.getInstance_8(StringUtil.getInstance_0().EMPTY_STRING, items, rectangle, formType, 15, true, self.basicColorFactory.BLACK, self.basicColorFactory.WHITE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setMenuForm_1(scrollSelectionForm)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var formType2 = FormTypeFactory.getInstance_0().getFormType_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var rectangle2 = self.formUtil.createFormRectangle_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    scrollSelectionForm.init_2(rectangle2, formType2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if not J.jsame(getMenuForm_0(), ScrollSelectionFormNoneFactory.getInstance_0()):
        setMenuInputProcessor_1(CommandFormInputProcessor.new().jinit_CommandFormInputProcessor_4(BasicArrayListD.new().jinit_BasicArrayListD_0(), J.jint(-1), self, getMenuForm_0()))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    open_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func open_0():
    BasicMotionGesturesHandler.getInstance_0().addListenerInterface_1(getMenuInputProcessor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    GameKeyEventHandler.getInstance_0().addListener_1(getMenuInputProcessor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func close_0():
    BasicMotionGesturesHandler.getInstance_0().removeListener_1(getMenuInputProcessor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    GameKeyEventHandler.getInstance_0().removeListener_1(getMenuInputProcessor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getSourceId_0():
    return DemoCanvas.id

func keyPressed_1(keyCode):
    keyPressedByDevice_2(keyCode, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyReleased_1(keyCode):
    keyReleasedByDevice_2(keyCode, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyRepeated_1(keyCode):
    keyRepeatedByDevice_2(keyCode, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyPressedByDevice_2(keyCode, deviceId):
    addGameKeyEvent_2(keyCode, false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyReleasedByDevice_2(keyCode, deviceId):
    removeGameKeyEvent_2(keyCode, false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyRepeatedByDevice_2(keyCode, deviceId):
    if self.isSingleKeyRepeatableProcessing:
        addGameKeyEvent_2(keyCode, true)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func addGameKeyEvent_2(keyCode, repeated):
    while true:
        var gameKey = self.inputToGameKeyMapping.getInstanceForCanvas_2(self, keyCode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(gameKey, self.NONE):
            var gameKeyEvent = self.gameKeyEventFactory.getInstanceForInput_2(self, gameKey)
            if JThrowable.any_pending and JThrowable.pending != null: break
            DownGameKeyEventHandler.getInstance_0().fireEvent_1(gameKeyEvent)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            if (self.lastKeyNotMapped != keyCode):
                self.lastKeyNotMapped = keyCode
                self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.gameInputStrings.NO_KEY).appendint_1(keyCode)), self, self.gameInputStrings.ADD_KEY_EVENT)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4("Key Event Error", self, self.gameInputStrings.ADD_KEY_EVENT, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeGameKeyEvent_2(keyCode, repeated):
    while true:
        var gameKey = self.inputToGameKeyMapping.getInstanceForCanvas_2(self, keyCode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if not J.jsame(gameKey, self.NONE):
            var gameKeyEvent = self.gameKeyEventFactory.getInstanceForInput_2(self, gameKey)
            if JThrowable.any_pending and JThrowable.pending != null: break
            UpGameKeyEventHandler.getInstance_0().fireEvent_1(gameKeyEvent)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.gameInputStrings.NO_KEY).appendint_1(keyCode)), self, self.gameInputStrings.REMOVE_KEY_EVENT)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4("Key Event Error", self, self.gameInputStrings.REMOVE_KEY_EVENT, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func pause_0():
    close_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setPaused_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameRunnable = NullWaitGameRunnable.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameCanvas.pause_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func unPause_0():
    open_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameCanvas.unPause_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameRunnable = self.gameCanvas.gameRunnable
    setPaused_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isPausable_0():
    if J.jsame(CurrentDisplayableFactory.getInstance_0().getUsedRunnable_0(), NullWaitGameRunnable.getInstance_0()):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isGameOver_0():
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(self.commonStrings.NOT_IMPLEMENTED).append_1(" since not a game")), self, "isGameOver")
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func setLoadStateHashtable_1(hashtable):
    self.logUtil.putF_3("Trying to continue a demo lol - only continue a game canvas not the demo", self, "setLoadStateHashtable")
    if JThrowable.any_pending and JThrowable.pending != null: return

func getLoadStateHashtable_0():
    self.logUtil.putF_3("Trying to continue a demo lol - only continue a game canvas not the demo", self, "getLoadStateHashtable")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.stdUtil.NULL_TABLE

func getCurrentStateHashtable_0():
    self.logUtil.putF_3("Trying to save the AI lol", self, "getCurrentStateHashtable")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.stdUtil.NULL_TABLE

func setHighScoreSubmitted_1(isNotUsed):
    pass

func paint_1(graphics):
    self.paintableInterface.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.paintedSpecialAnimationInterface.paintXY_3(graphics, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.highScoresPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getBasicGameDemoPaintable_0().paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.overlayPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fullscreenPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.progressPaintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintThreed_1(graphics):
    self.paintableInterface.paintThreed_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.paintedSpecialAnimationInterface.paintThreedXYZ_4(graphics, 0, 0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func processGameOver_0():
    self.logUtil.putF_3("Not Implemented since not a game", self, "setGameOver")
    if JThrowable.any_pending and JThrowable.pending != null: return

func demoStateChange_0():
    var newState = (((int(self.state + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if (newState > 2):
        newState = 0
    elif (newState == 2):
        if (not self.highScoresHelper.isAnyHighScores_0()):
            newState = 0
        else:
            var highScores = self.highScoresHelper.getNextHighScores_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(highScores, NullHighScoresSingletonFactory.getInstance_0()):
                newState = 0
            else:
                getRealHighScoresPaintable_0().setHighScores_1(highScores)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    setState_1(newState)
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateDemoState_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateDemoState_0():
    PreLogUtil.put_3(J.d_toString_0(SmallIntegerSingletonFactory.getInstance_0().createInstance_1(self.state)), self, self.SET_STATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getBasicGameDemoPaintable_0().setState_1(self.state)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.state == 0):
        self.highScoresPaintable = NullPaintable.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.paintedSpecialAnimationInterface = getSpecialAnimationInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if ((not self.demoGameRunnable.isRunning_0()) and self.gameCanvas.isInitialized_0()):
            getSpecialAnimationInterface_0().reset_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (self.state == 1):
        self.paintedSpecialAnimationInterface = SpecialAnimation.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (self.state == 2):
        self.highScoresPaintable = getRealHighScoresPaintable_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gameAdState = self.gameAdStateFactory.getCurrentInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    gameAdState.processPageAdState_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getNextRandom_0():
    JThrowable.jraise(Exception.new().jinit_Exception_1(self.commonStrings.NOT_IMPLEMENTED))
    return 0

func createGameLayerManager_1(randomValue):
    JThrowable.jraise(Exception.new().jinit_Exception_1(self.commonStrings.NOT_IMPLEMENTED))
    return J.jnil()

func createRunnable_1(randomLevel):
    JThrowable.jraise(Exception.new().jinit_Exception_1(self.commonStrings.NOT_IMPLEMENTED))
    return J.jnil()

func create_0():
    PreLogUtil.put_3(self.commonStrings.START, self, "create")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.highScoresPaintable = NullPaintable.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var randomLevel = getNextRandom_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameCanvas = createRunnable_1(randomLevel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.basicColor = self.gameCanvas.getLayerManager_0().getForegroundBasicColor_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getRealHighScoresPaintable_0().setBasicColorP_1(self.basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameCanvas.setGameCanvasStartListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gameInfo = self.gameCanvas.getLayerManager_0().getGameInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getHighScoresFactoryInterface_0().fetchHighScores_2(gameInfo, self.highScoresHelper)
    if JThrowable.any_pending and JThrowable.pending != null: return

func start_0():
    var gameCanvas = self.gameCanvas
    PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Game Thread in DemoCanvas: ").append_1(self.stringUtil.toString_1(gameCanvas))), self, self.commonStrings.START)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.canvasThread = self.threadFactoryUtil.getInstanceGameCanvasRunnable_1(gameCanvas)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameCanvas.setThread_1(self.canvasThread)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.threadFactoryUtil.start_1(self.canvasThread)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (getWait_0() == NullWaitGameRunnable.getInstance_0().WAIT):
        setWait_1(getTempWait_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func preDemoProcess_0():
    if ((not self.gameCanvas.isInitialized_0()) or J.jsame(self.gameCanvas.getTitle_0(), NullGameCanvas.jget_NO_GAME())):
        if AllBinaryMediaManager.update_0():
            if (not PrimaryPlayerQueueFactory.getInstance_0().process_0()):
                SecondaryPlayerQueueFactory.getInstance_0().process_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.overlayPaintable.update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func process_0():
    super.process_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getMenuInputProcessor_0().processInputList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    preDemoProcess_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.state == 0):
        var indexedAnimationBehavior = (getSpecialAnimationInterface_0().getAnimationBehavior_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (indexedAnimationBehavior.loopIndex < 1):
            self.timeDelayHelper.setStartTimeTNT_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        var demoGameMidlet = getCustomCommandListener_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not J.jsame(self.gameCanvas, NullGameCanvas.getInstance_0()) and self.gameCanvas.isGameOver_0()):
            stopGameDemo_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var randomLevel = getNextRandom_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var gameInfo = self.gameCanvas.getLayerManager_0().getGameInfo_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            gameInfo.setCurrentLevel_1(randomLevel)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.gameCanvas.setGameOver_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: return
            start_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        elif (J.jsame(self.gameCanvas, NullGameCanvas.getInstance_0()) and demoGameMidlet.isReady_0()):
            if (not self.demoGameRunnable.isRunning_0()):
                startDemoGame_0()
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.demoGameRunnable.setRunning_1(true)
                if JThrowable.any_pending and JThrowable.pending != null: return
                var thread = self.threadFactoryUtil.getInstanceForRunnable_1(self.demoGameRunnable)
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.demoGameRunnable.setThread_1(thread)
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.threadFactoryUtil.start_1(thread)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func startDemoGame_0():
    DemoCanvasProgressUtil.showProgress_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func stopGameDemo_0():
    if not J.jsame(self.gameCanvas, NullGameCanvas.getInstance_0()):
        self.logUtil.putF_3("Set Running False", self, "stopGameDemo")
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.gameCanvas.setRunning_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    ThreadUtil.getInstance_0().join_1(self.canvasThread)
    if JThrowable.any_pending and JThrowable.pending != null: return

func showGamePaintable_0():
    var METHOD_NAME = "showGamePaintable"
    PreLogUtil.put_3(self.commonStrings.START, self, METHOD_NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var isDefault = J2MEUtil.isHTML_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((not J.jsame(self.gameCanvas, NullGameCanvas.getInstance_0()) and (((self.gameCanvas.isRunning_0() or isDefault) or SWTUtil.jget_isSWT()))) and (not (J.jsame(self.gameCanvas.getType_0(), NullGameCanvas.jget_TYPE())))):
        self.gameRunnable = self.gameCanvas.gameRunnable
        PreLogUtil.put_3("Showing Game", self, METHOD_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setPaintableInterface_1(self.gameCanvas)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.gameRunnable = NullWaitGameRunnable.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        PreLogUtil.put_3("Not Showing Game", self, METHOD_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setPaintableInterface_1(getDefaultPaintableInterface_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isReadyForStateChange_0():
    return ((not self.demoGameRunnable.isRunning_0()) and self.gameCanvas.isInitialized_0())

func processGame_0():
    self.gameRunnable.run_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((not self.specialAnimationInterface.isComplete_0()) and isReadyForStateChange_0()):
        self.specialAnimationInterface.nextFrame_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.timeDelayHelper.isTimeTNT_0() and isReadyForStateChange_0()):
        demoStateChange_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func run_0():
    self.logUtil.putF_3(self.commonStrings.START_RUNNABLE, self, self.commonStrings.RUN)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var progressCanvas = ProgressCanvasFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var features = Features.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        progressCanvas.addNormalPortion_2(50, "Demo Thread")
        if JThrowable.any_pending and JThrowable.pending != null: break
        setCurrentThread_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        setRunning_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if features.isFeature_1(MainFeatureFactory.getInstance_0().LOAD_ONDEMAND):
            progressCanvas.end_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            progressCanvas.addNormalPortion_2(50, "Demo Thread Running")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.fullScreenUtil.initOnRun_2(self, getCustomCommandListener_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        initMenu_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        initPostPaint_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateDemoState_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if features.isDefault_1(openGLFeatureFactory.OPENGL_AS_GAME_THREAD):
            while (J.jsame(self.gameCanvas, NullGameCanvas.getInstance_0()) or (not self.gameCanvas.isInitialized_0())):
                self.loopTimeHelper.setStartTimeTNT_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                processGame_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                processLoopSleep_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var demoGameRunnable = DemoGameRunnable.new().jinit_DemoGameRunnable_1(self)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var currentDisplayableFactory = CurrentDisplayableFactory.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            currentDisplayableFactory.setRunnable_1(demoGameRunnable)
            if JThrowable.any_pending and JThrowable.pending != null: break
            currentDisplayableFactory.setMyCanvas_1(self)
            if JThrowable.any_pending and JThrowable.pending != null: break
            OpenGLThreadUtil.getInstance_0().onResume_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (features.isDefault_1(openGLFeatureFactory.OPENGL_AS_GAME_THREAD) or J2MEUtil.isHTML_0()):
            var demoGameRunnable = DemoGameRunnable.new().jinit_DemoGameRunnable_1(self)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var currentDisplayableFactory = CurrentDisplayableFactory.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            currentDisplayableFactory.setRunnable_1(demoGameRunnable)
            if JThrowable.any_pending and JThrowable.pending != null: break
            currentDisplayableFactory.setMyCanvas_1(self)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            runCanvasLoop_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(self.commonStrings.END_RUNNABLE, self, self.commonStrings.RUN)
    if JThrowable.any_pending and JThrowable.pending != null: return

func runCanvasLoop_0():
    while isRunning_0():
        run3_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    end_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func run3_0():
    self.loopTimeHelper.setStartTimeTNT_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    processGame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    processLoopSleep_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setRunning_1(running):
    super.setRunning_1(running)
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var features = Features.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if running:
            pass
        else:
            if (((features.isDefault_1(openGLFeatureFactory.OPENGL) or J2MEUtil.isHTML_0())) or SWTUtil.jget_isSWT()):
                var currentDisplayableFactory = CurrentDisplayableFactory.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                currentDisplayableFactory.clearRunnable_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                end_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.SET_RUNNING, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func end_0():
    var progressCanvas = ProgressCanvasFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.baseGameStatistics.add_1(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(DemoCanvas.BOT_GAME_STATS).append_1(J.d_toString_0(self.baseGameStatistics)).append_1(CommonSeps.getInstance_0().NEW_LINE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.baseGameStatistics.init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if features.isFeature_1(MainFeatureFactory.getInstance_0().LOAD_ONDEMAND):
        progressCanvas.start_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3("Demo End", self, self.commonStrings.RUN)
    if JThrowable.any_pending and JThrowable.pending != null: return
    close_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    DisplayChangeEventHandler.getInstance_0().removeListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    stopGameDemo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setGameState_1(gameState):
    pass

func getGameState_0():
    return self.gameStateFactory.PLAYING_GAME_STATE

func getGameCanvasRunnableInterface_0():
    return self.gameCanvas

func isDemoLoading_0():
    var gameCanvas = self.gameCanvas
    if J.jsame(gameCanvas, NullGameCanvas.getInstance_0()):
        return true
    elif gameCanvas.isInitialized_0():
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func getState_0():
    return self.state

func setState_1(state):
    self.state = state

func isHighScoreSubmitted_0():
    self.logUtil.putF_3("Wow the AI got a high score!", self, "isHighScoreSubmitted")
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func getRealHighScoresPaintable_0():
    return self.realHighScoresPaintable

func setSpecialAnimationInterface_1(specialAnimationInterface):
    specialAnimationInterface.setFrame_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.specialAnimationInterface = specialAnimationInterface

func getSpecialAnimationInterface_0():
    return self.specialAnimationInterface

func setPaintableInterface_1(paintableInterface):
    self.paintableInterface = paintableInterface

func getPaintableInterface_0():
    return self.paintableInterface

func setDefaultPaintableInterface_1(defaultPaintableInterface):
    self.defaultPaintableInterface = defaultPaintableInterface

func getDefaultPaintableInterface_0():
    return self.defaultPaintableInterface

func getHighScoresFactoryInterface_0():
    return self.highScoresFactoryInterface

func setMenuInputProcessor_1(menuInputProcessor):
    self.menuInputProcessor = menuInputProcessor

func getMenuInputProcessor_0():
    return self.menuInputProcessor

func getMenuForm_0():
    return self.menuForm

func setMenuForm_1(menuForm):
    self.menuForm = menuForm

func isInitialized_0():
    return self.initialized

func getOverlayPaintable_0():
    return self.overlayPaintable

func setBasicGameDemoPaintable_1(basicGameDemoPaintable):
    self.basicGameDemoPaintable = basicGameDemoPaintable

func getBasicGameDemoPaintable_0():
    return self.basicGameDemoPaintable

func setTempWait_1(tempWait):
    self.tempWait = tempWait

func getTempWait_0():
    return self.tempWait

func isSingleThread_0():
    return (OpenGLFeatureUtil.getInstance_0().isAnyThreed_0() or SWTUtil.jget_isSWT())

func isRunningInAnotherThread_0():
    var features = Features.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var openGLFeatureFactory = OpenGLFeatureFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if features.isDefault_1(openGLFeatureFactory.OPENGL_AS_GAME_THREAD):
        return true
    else:
        return isRunning_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false

func getGameInitializationInterfaceFactoryInterface_0():
    return self.gameInitializationInterfaceFactoryInterface

func getType_0():
    return DemoCanvas.TYPE_DemoCanvas

func getTitle_0():
    return super.getTitle_0()

func isPaused_0():
    return super.isPaused_0()

