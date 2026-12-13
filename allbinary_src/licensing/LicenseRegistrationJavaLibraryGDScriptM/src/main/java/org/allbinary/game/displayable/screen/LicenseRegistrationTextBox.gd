# Generated Code Do Not Modify
# package org.allbinary.game.displayable.screen
class_name LicenseRegistrationTextBox
extends CustomTextBox

const jinterfaces_LicenseRegistrationTextBox = " "
const jclassname_LicenseRegistrationTextBox = "org.allbinary.game.displayable.screen.LicenseRegistrationTextBox"
var logUtil_LicenseRegistrationTextBox = null
var pleaseWaitPaintable = null
var paintable = null
static var DISPLAY_COMMAND = null
static func jget_DISPLAY_COMMAND():
    jclinit_LicenseRegistrationTextBox()
    return DISPLAY_COMMAND
static func jset_DISPLAY_COMMAND(value):
    jclinit_LicenseRegistrationTextBox()
    DISPLAY_COMMAND = value
    return value
static var SUBMIT_COMMAND = null
static func jget_SUBMIT_COMMAND():
    jclinit_LicenseRegistrationTextBox()
    return SUBMIT_COMMAND
static func jset_SUBMIT_COMMAND(value):
    jclinit_LicenseRegistrationTextBox()
    SUBMIT_COMMAND = value
    return value

static var jclinitstate_LicenseRegistrationTextBox = false
static func jclinit_LicenseRegistrationTextBox():
    if jclinitstate_LicenseRegistrationTextBox:
        return
    jclinitstate_LicenseRegistrationTextBox = true
    DISPLAY_COMMAND = Command.new().jinit_Command_4("Register", StringUtil.getInstance_0().EMPTY_STRING, Command.jget_SCREEN(), 3)
    SUBMIT_COMMAND = Command.new().jinit_Command_4("Submit", StringUtil.getInstance_0().EMPTY_STRING, Command.jget_SCREEN(), 3)

func jfields_LicenseRegistrationTextBox():
    self.logUtil_LicenseRegistrationTextBox = LogUtil.getInstance_0()
    self.pleaseWaitPaintable = SimpleTextPaintable.new().jinit_SimpleTextPaintable_2(self.commonStrings.PLEASE_WAIT, BasicColorFactory.getInstance_0().WHITE)
    self.paintable = NullPaintable.getInstance_0()
    return self

func jinit_LicenseRegistrationTextBox_3(cmdListener, backgrounBasicColor, foregroundBasicColor):
    jclinit_LicenseRegistrationTextBox()
    super.jinit_CustomTextBox_8(cmdListener, "Enter Registration Code:", StringUtil.getInstance_0().EMPTY_STRING, 60, TextField.jget_ANY(), JFont.getDefaultFont_0(), backgrounBasicColor, foregroundBasicColor)
    self.jfields_LicenseRegistrationTextBox()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initCommands_1(cmdListener):
    removeAllCommands_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    addCommand_1(GameCommandsFactory.getInstance_0().CLOSE_AND_SHOW_GAME_CANVAS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addCommand_1(GameCommandsFactory.getInstance_0().TOGGLE_KEYBOARD)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addCommand_1(LicenseRegistrationTextBox.SUBMIT_COMMAND)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setCommandListener_1(cmdListener)
    if JThrowable.any_pending and JThrowable.pending != null: return

func open_0():
    while true:
        var virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        virtualKeyboardEventHandler.fireEvent_1(virtualKeyboardEventHandler.SHOW_EVENT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil_LicenseRegistrationTextBox.put_4(self.commonStrings.EXCEPTION, self, "open", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.open_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.paintable = NullPaintable.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func close_0():
    while true:
        var virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        virtualKeyboardEventHandler.fireEvent_1(virtualKeyboardEventHandler.HIDE_EVENT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil_LicenseRegistrationTextBox.put_4(self.commonStrings.EXCEPTION, self, "open", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.paintable = self.pleaseWaitPaintable
    repaint_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    super.close_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    super.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.paintable.paint_1(graphics)
    if JThrowable.any_pending and JThrowable.pending != null: return

func submit_0():
    var commandListener = getCustomCommandListener_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    commandListener.commandAction_2(LicenseRegistrationTextBox.SUBMIT_COMMAND, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

