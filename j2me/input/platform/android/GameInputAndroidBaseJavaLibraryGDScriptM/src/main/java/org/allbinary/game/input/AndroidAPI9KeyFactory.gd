# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name AndroidAPI9KeyFactory
extends AndroidKeyFactory

const jinterfaces_AndroidAPI9KeyFactory = " "
const jclassname_AndroidAPI9KeyFactory = "org.allbinary.game.input.AndroidAPI9KeyFactory"
static var instance = null
static func jget_instance():
    jclinit_AndroidAPI9KeyFactory()
    return instance
static func jset_instance(value):
    jclinit_AndroidAPI9KeyFactory()
    instance = value
    return value

static var jclinitstate_AndroidAPI9KeyFactory = false
static func jclinit_AndroidAPI9KeyFactory():
    if jclinitstate_AndroidAPI9KeyFactory:
        return
    jclinitstate_AndroidAPI9KeyFactory = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_AndroidAPI9KeyFactory():
    return self

static func getInstance_0():
    jclinit_AndroidAPI9KeyFactory()
    if J.jsame(AndroidAPI9KeyFactory.instance, NullUtil.getInstance_0().NULL_OBJECT):
        AndroidAPI9KeyFactory.instance = AndroidAPI9KeyFactory.new().jinit_AndroidAPI9KeyFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return AndroidAPI9KeyFactory.instance

func jinit_AndroidAPI9KeyFactory_0():
    jclinit_AndroidAPI9KeyFactory()
    super.jinit_AndroidKeyFactory_0()
    self.jfields_AndroidAPI9KeyFactory()
    self.KEYCODE_BUTTON_L1 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_L1(), "BUTTON L1")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_R1 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_R1(), "BUTTON R1")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_THUMBR = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_THUMBR(), "BUTTON THUMBR")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_THUMBL = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_THUMBL(), "BUTTON THUMBL")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_START = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_START(), "BUTTON START")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_MODE = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_MODE(), "BUTTON MODE")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_B = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_B(), "BUTTON B")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_A = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_A(), "BUTTON A")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_X = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_X(), "BUTTON X")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_Y = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_Y(), "BUTTON Y")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_L2 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_L2(), "BUTTON L2")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_R2 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_R2(), "BUTTON R2")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_SELECT = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_SELECT(), "BUTTON SELECT")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_C = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_C(), "BUTTON C")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_Z = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_Z(), "BUTTON Z")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

