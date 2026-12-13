# Generated Code Do Not Modify
# package org.allbinary.android.input.api3
class_name VirtualKeyboardAPI3
extends VirtualKeyboard

const jinterfaces_VirtualKeyboardAPI3 = " VirtualKeyboardEventListenerInterface "
const jclassname_VirtualKeyboardAPI3 = "org.allbinary.android.input.api3.VirtualKeyboardAPI3"
var virtualKeyboard = false
var activity = null
var showVirtualKeyboardRunnable = null
var hideVirtualKeyboardRunnable = null
static var MAX_API = 0
static func jget_MAX_API():
    jclinit_VirtualKeyboardAPI3()
    return MAX_API
static func jset_MAX_API(value):
    jclinit_VirtualKeyboardAPI3()
    MAX_API = value
    return value
static var MIN_API = 3
static func jget_MIN_API():
    jclinit_VirtualKeyboardAPI3()
    return MIN_API
static func jset_MIN_API(value):
    jclinit_VirtualKeyboardAPI3()
    MIN_API = value
    return value

static var jclinitstate_VirtualKeyboardAPI3 = false
static func jclinit_VirtualKeyboardAPI3():
    if jclinitstate_VirtualKeyboardAPI3:
        return
    jclinitstate_VirtualKeyboardAPI3 = true
    MAX_API = Integer.MAX_VALUE

func jfields_VirtualKeyboardAPI3():
    return self

func jinit_VirtualKeyboardAPI3_1(activity):
    jclinit_VirtualKeyboardAPI3()
    super.jinit_VirtualKeyboard_0()
    self.jfields_VirtualKeyboardAPI3()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.activity = activity
    self.showVirtualKeyboardRunnable = ShowVirtualKeyboardRunnable.new().jinit_ShowVirtualKeyboardRunnable_1(self.activity)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.hideVirtualKeyboardRunnable = HideVirtualKeyboardRunnable.new().jinit_HideVirtualKeyboardRunnable_1(self.activity)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var virtualKeyboardEventHandler = VirtualKeyboardEventHandler.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    virtualKeyboardEventHandler.removeAllListeners_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    virtualKeyboardEventHandler.addListenerInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func onEvent_1(eventObject):
    ForcedLogUtil.log_2(EventStrings.getInstance_0().PERFORMANCE_MESSAGE, self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onVirtualKeyboardEvent_1(virtualKeyboardEvent):
    var isShow = virtualKeyboardEvent.getSource_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.d_booleanValue_0(isShow):
        showVirtualKeyboard_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        hideVirtualKeyboard_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func forceHide_0():
    hideVirtualKeyboard_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func hide_0():
    if self.virtualKeyboard:
        forceHide_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func showVirtualKeyboard_0():
    self.activity.runOnUiThread_1(self.showVirtualKeyboardRunnable)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.virtualKeyboard = true

func hideVirtualKeyboard_0():
    self.activity.runOnUiThread_1(self.hideVirtualKeyboardRunnable)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.virtualKeyboard = false

