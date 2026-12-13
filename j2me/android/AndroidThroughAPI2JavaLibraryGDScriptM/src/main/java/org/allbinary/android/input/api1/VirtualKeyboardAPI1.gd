# Generated Code Do Not Modify
# package org.allbinary.android.input.api1
class_name VirtualKeyboardAPI1
extends VirtualKeyboard

const jinterfaces_VirtualKeyboardAPI1 = " VirtualKeyboardEventListenerInterface "
const jclassname_VirtualKeyboardAPI1 = "org.allbinary.android.input.api1.VirtualKeyboardAPI1"
static var MIN_API = 1
static func jget_MIN_API():
    return MIN_API
static func jset_MIN_API(value):
    MIN_API = value
    return value
static var MAX_API = 2
static func jget_MAX_API():
    return MAX_API
static func jset_MAX_API(value):
    MAX_API = value
    return value

func jfields_VirtualKeyboardAPI1():
    return self

func jinit_VirtualKeyboardAPI1_1(activity):
    super.jinit_VirtualKeyboard_0()
    self.jfields_VirtualKeyboardAPI1()
    pass
    return self

func onVirtualKeyboardEvent_1(virtualKeyboardEvent):
    super.onVirtualKeyboardEvent_1(virtualKeyboardEvent)
    if JThrowable.any_pending and JThrowable.pending != null: return

func onEvent_1(eventObject):
    super.onEvent_1(eventObject)
    if JThrowable.any_pending and JThrowable.pending != null: return

