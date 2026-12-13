# Generated Code Do Not Modify
# package org.allbinary.android.input
class_name VirtualKeyboard
extends JObject

const jinterfaces_VirtualKeyboard = " "
const jclassname_VirtualKeyboard = "org.allbinary.android.input.VirtualKeyboard"
static var NULL_VIRTUAL_KEYBOARD = null
static func jget_NULL_VIRTUAL_KEYBOARD():
    jclinit_VirtualKeyboard()
    return NULL_VIRTUAL_KEYBOARD
static func jset_NULL_VIRTUAL_KEYBOARD(value):
    jclinit_VirtualKeyboard()
    NULL_VIRTUAL_KEYBOARD = value
    return value

static var jclinitstate_VirtualKeyboard = false
static func jclinit_VirtualKeyboard():
    if jclinitstate_VirtualKeyboard:
        return
    jclinitstate_VirtualKeyboard = true
    NULL_VIRTUAL_KEYBOARD = VirtualKeyboard.new().jinit_VirtualKeyboard_0()

func jfields_VirtualKeyboard():
    return self

func jinit_VirtualKeyboard_0():
    jclinit_VirtualKeyboard()
    super.jinit_JObject_0()
    self.jfields_VirtualKeyboard()
    return self

func onEvent_1(eventObject):
    ForcedLogUtil.log_2(EventStrings.getInstance_0().PERFORMANCE_MESSAGE, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onVirtualKeyboardEvent_1(virtualKeyboardEvent):
    pass

func forceHide_0():
    pass

func hide_0():
    pass

