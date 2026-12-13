# Generated Code Do Not Modify
# package org.allbinary.android.input
class_name VirtualKeyboardFactory
extends JObject

const jinterfaces_VirtualKeyboardFactory = " "
const jclassname_VirtualKeyboardFactory = "org.allbinary.android.input.VirtualKeyboardFactory"
static var virtualKeyboard = null
static func jget_virtualKeyboard():
    jclinit_VirtualKeyboardFactory()
    return virtualKeyboard
static func jset_virtualKeyboard(value):
    jclinit_VirtualKeyboardFactory()
    virtualKeyboard = value
    return value

static var jclinitstate_VirtualKeyboardFactory = false
static func jclinit_VirtualKeyboardFactory():
    if jclinitstate_VirtualKeyboardFactory:
        return
    jclinitstate_VirtualKeyboardFactory = true
    virtualKeyboard = VirtualKeyboard.NULL_VIRTUAL_KEYBOARD

func jfields_VirtualKeyboardFactory():
    return self

func jinit_VirtualKeyboardFactory_0():
    jclinit_VirtualKeyboardFactory()
    super.jinit_JObject_0()
    self.jfields_VirtualKeyboardFactory()
    return self

static func init_1(activity):
    jclinit_VirtualKeyboardFactory()
    var SDK_VERSION = AndroidInfoFactory.getInstance_0().getVersion_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (SDK_VERSION <= 2):
        VirtualKeyboardFactory.virtualKeyboard = VirtualKeyboardAPI1.new().jinit_VirtualKeyboardAPI1_1(activity)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        VirtualKeyboardFactory.virtualKeyboard = VirtualKeyboardAPI3.new().jinit_VirtualKeyboardAPI3_1(activity)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func getInstance_0():
    jclinit_VirtualKeyboardFactory()
    return VirtualKeyboardFactory.virtualKeyboard

