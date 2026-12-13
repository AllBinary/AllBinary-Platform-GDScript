# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name AndroidAPI12KeyFactory
extends AndroidAPI9KeyFactory

const jinterfaces_AndroidAPI12KeyFactory = " "
const jclassname_AndroidAPI12KeyFactory = "org.allbinary.game.input.AndroidAPI12KeyFactory"
static var instance12 = null
static func jget_instance12():
    jclinit_AndroidAPI12KeyFactory()
    return instance12
static func jset_instance12(value):
    jclinit_AndroidAPI12KeyFactory()
    instance12 = value
    return value

static var jclinitstate_AndroidAPI12KeyFactory = false
static func jclinit_AndroidAPI12KeyFactory():
    if jclinitstate_AndroidAPI12KeyFactory:
        return
    jclinitstate_AndroidAPI12KeyFactory = true
    instance12 = NullUtil.getInstance_0().NULL_OBJECT

func jfields_AndroidAPI12KeyFactory():
    return self

static func getAPI12Instance_0():
    jclinit_AndroidAPI12KeyFactory()
    if J.jsame(AndroidAPI12KeyFactory.instance12, NullUtil.getInstance_0().NULL_OBJECT):
        AndroidAPI12KeyFactory.instance12 = AndroidAPI12KeyFactory.new().jinit_AndroidAPI12KeyFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return AndroidAPI12KeyFactory.instance12

func jinit_AndroidAPI12KeyFactory_0():
    jclinit_AndroidAPI12KeyFactory()
    super.jinit_AndroidAPI9KeyFactory_0()
    self.jfields_AndroidAPI12KeyFactory()
    self.KEYCODE_BUTTON_1 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_1(), "BUTTON 1")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_10 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_10(), "BUTTON 10")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_11 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_11(), "BUTTON 11")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_12 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_12(), "BUTTON 12")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_13 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_13(), "BUTTON 13")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_14 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_14(), "BUTTON 14")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_15 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_15(), "BUTTON 15")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_16 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_16(), "BUTTON 16")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_2 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_2(), "BUTTON 2")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_3 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_3(), "BUTTON 3")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_4 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_4(), "BUTTON 4")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_5 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_5(), "BUTTON 5")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_6 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_6(), "BUTTON 6")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_7 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_7(), "BUTTON 7")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_8 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_8(), "BUTTON 8")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.KEYCODE_BUTTON_9 = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BUTTON_9(), "BUTTON 9")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

