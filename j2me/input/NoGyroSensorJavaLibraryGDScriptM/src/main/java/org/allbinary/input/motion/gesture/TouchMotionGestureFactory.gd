# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture
class_name TouchMotionGestureFactory
extends JObject

const jinterfaces_TouchMotionGestureFactory = " "
const jclassname_TouchMotionGestureFactory = "org.allbinary.input.motion.gesture.TouchMotionGestureFactory"
var LEFT = null
var RIGHT = null
var UP = null
var DOWN = null
var PRESSED = null
var RELEASED = null
var DIAGONAL_DOWN_RIGHT = null
var DIAGONAL_DOWN_LEFT = null
var DIAGONAL_UP_RIGHT = null
var DIAGONAL_UP_LEFT = null
var SCROLL_UP = null
var SCROLL_DOWN = null
var NO_MOTION = null
var LAST_MOTION = null
static var instance = null
static func jget_instance():
    jclinit_TouchMotionGestureFactory()
    return instance
static func jset_instance(value):
    jclinit_TouchMotionGestureFactory()
    instance = value
    return value

static var jclinitstate_TouchMotionGestureFactory = false
static func jclinit_TouchMotionGestureFactory():
    if jclinitstate_TouchMotionGestureFactory:
        return
    jclinitstate_TouchMotionGestureFactory = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_TouchMotionGestureFactory():
    return self

static func getInstance_0():
    jclinit_TouchMotionGestureFactory()
    if J.jsame(TouchMotionGestureFactory.instance, NullUtil.getInstance_0().NULL_OBJECT):
        TouchMotionGestureFactory.instance = TouchMotionGestureFactory.new().jinit_TouchMotionGestureFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return TouchMotionGestureFactory.instance

func jinit_TouchMotionGestureFactory_0():
    jclinit_TouchMotionGestureFactory()
    super.jinit_JObject_0()
    self.jfields_TouchMotionGestureFactory()
    var MAX = InputFactory.getInstance_0().MAX
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.LEFT = MotionGestureInput.new().jinit_MotionGestureInput_2((((int(MAX - 3) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Left Touch")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.RIGHT = MotionGestureInput.new().jinit_MotionGestureInput_2((((int(MAX - 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Right Touch")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.UP = MotionGestureInput.new().jinit_MotionGestureInput_2((((int(MAX - 5) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Up Touch")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.DOWN = MotionGestureInput.new().jinit_MotionGestureInput_2((((int(MAX - 6) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Down Touch")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.PRESSED = MotionGestureInput.new().jinit_MotionGestureInput_2((((int(MAX - 7) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Screen Press")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.RELEASED = MotionGestureInput.new().jinit_MotionGestureInput_2((((int(MAX - 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Released")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.DIAGONAL_DOWN_RIGHT = MotionGestureInput.new().jinit_MotionGestureInput_2((((int(MAX - 9) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Diagonal Dn R")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.DIAGONAL_DOWN_LEFT = MotionGestureInput.new().jinit_MotionGestureInput_2((((int(MAX - 10) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Diagonal Dn L")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.DIAGONAL_UP_RIGHT = MotionGestureInput.new().jinit_MotionGestureInput_2((((int(MAX - 11) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Diagonal Up R")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.DIAGONAL_UP_LEFT = MotionGestureInput.new().jinit_MotionGestureInput_2((((int(MAX - 12) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Diagonal Up L")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.SCROLL_UP = MotionGestureInput.new().jinit_MotionGestureInput_2((((int(MAX - 13) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Scroll Up")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.SCROLL_DOWN = MotionGestureInput.new().jinit_MotionGestureInput_2((((int(MAX - 14) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Scroll Down")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.NO_MOTION = MotionGestureInput.new().jinit_MotionGestureInput_2((((int(MAX - 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "No Motion")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.LAST_MOTION = MotionGestureInput.new().jinit_MotionGestureInput_2((((int(MAX - 19) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), "Last Motion")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

