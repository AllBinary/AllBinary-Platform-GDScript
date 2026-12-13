# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
class_name BasicTouchInputFactory
extends JObject

const jinterfaces_BasicTouchInputFactory = " "
const jclassname_BasicTouchInputFactory = "org.allbinary.input.motion.button.BasicTouchInputFactory"
var logUtil = null
var SPECIAL_BUTTON_SEVEN_TESTING_ONLY = null
var SPECIAL_BUTTON_EIGHT_TESTING_ONLY = null
var SPECIAL_BUTTON_SIX = null
var SPECIAL_BUTTON_FIVE = null
var SPECIAL_BUTTON_FOUR = null
var SPECIAL_BUTTON_THREE = null
var SPECIAL_BUTTON_TWO = null
var SPECIAL_BUTTON_ONE = null
var UP = null
var LEFT = null
var RIGHT = null
var DOWN = null
var NONE = null
var initialized = false
var list = null
static var instance = null
static func jget_instance():
    jclinit_BasicTouchInputFactory()
    return instance
static func jset_instance(value):
    jclinit_BasicTouchInputFactory()
    instance = value
    return value

static var jclinitstate_BasicTouchInputFactory = false
static func jclinit_BasicTouchInputFactory():
    if jclinitstate_BasicTouchInputFactory:
        return
    jclinitstate_BasicTouchInputFactory = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_BasicTouchInputFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.list = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

static func getInstance_0():
    jclinit_BasicTouchInputFactory()
    if J.jsame(BasicTouchInputFactory.instance, NullUtil.getInstance_0().NULL_OBJECT):
        BasicTouchInputFactory.instance = BasicTouchInputFactory.new().jinit_BasicTouchInputFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return BasicTouchInputFactory.instance

func jinit_BasicTouchInputFactory_0():
    jclinit_BasicTouchInputFactory()
    super.jinit_JObject_0()
    self.jfields_BasicTouchInputFactory()
    var MAX = InputFactory.getInstance_0().MAX
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY = TouchButtonInput.new().jinit_TouchButtonInput_2((((int(MAX - 41) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Button 7 - Testing Only May Cross Over Key Values")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY = TouchButtonInput.new().jinit_TouchButtonInput_2((((int(MAX - 42) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Button 8 - Testing Only May Cross Over Key Values")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.SPECIAL_BUTTON_SIX = TouchButtonInput.new().jinit_TouchButtonInput_2((((int(MAX - 30) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Button 6")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.SPECIAL_BUTTON_FIVE = TouchButtonInput.new().jinit_TouchButtonInput_2((((int(MAX - 31) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Button 5")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.SPECIAL_BUTTON_FOUR = TouchButtonInput.new().jinit_TouchButtonInput_2((((int(MAX - 32) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Button 4")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.SPECIAL_BUTTON_THREE = TouchButtonInput.new().jinit_TouchButtonInput_2((((int(MAX - 33) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Button 3")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.SPECIAL_BUTTON_TWO = TouchButtonInput.new().jinit_TouchButtonInput_2((((int(MAX - 34) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Button 2")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.SPECIAL_BUTTON_ONE = TouchButtonInput.new().jinit_TouchButtonInput_2((((int(MAX - 35) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Button 1")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.UP = TouchButtonInput.new().jinit_TouchButtonInput_2((((int(MAX - 36) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Up Button")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.LEFT = TouchButtonInput.new().jinit_TouchButtonInput_2((((int(MAX - 37) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Left Button")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.RIGHT = TouchButtonInput.new().jinit_TouchButtonInput_2((((int(MAX - 38) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Right Button")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.DOWN = TouchButtonInput.new().jinit_TouchButtonInput_2((((int(MAX - 39) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Down Button")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.NONE = TouchButtonInput.new().jinit_TouchButtonInput_2((((int(MAX - 40) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "No Button")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_1(inputToGameKeyMapping):
    if (not self.initialized):
        self.initialized = true
        self.list.add_1(self.UP)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.list.add_1(self.LEFT)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.list.add_1(self.RIGHT)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.list.add_1(self.DOWN)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.list.add_1(self.SPECIAL_BUTTON_TWO)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.list.add_1(self.SPECIAL_BUTTON_FOUR)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.list.add_1(self.SPECIAL_BUTTON_THREE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.list.add_1(self.SPECIAL_BUTTON_ONE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.list.add_1(self.SPECIAL_BUTTON_FIVE)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.list.add_1(self.SPECIAL_BUTTON_SIX)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.list.add_1(self.SPECIAL_BUTTON_SIX)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.list.add_1(self.SPECIAL_BUTTON_SEVEN_TESTING_ONLY)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.list.add_1(self.SPECIAL_BUTTON_EIGHT_TESTING_ONLY)
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateAllFromList_2(self.list, inputToGameKeyMapping)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateAll_1(inputToGameKeyMapping):
    updateAllFromList_2(self.list, inputToGameKeyMapping)
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateAllFromList_2(list, inputToGameKeyMapping):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().START_LABEL).appendint_1(list.size_0())), self, "updateAll")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var touchButtonInput = null
    if true:
        var index = (((int(list.size_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            touchButtonInput = list.objectArray[index]
            touchButtonInput.update_1(inputToGameKeyMapping)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getList_0():
    return self.list

