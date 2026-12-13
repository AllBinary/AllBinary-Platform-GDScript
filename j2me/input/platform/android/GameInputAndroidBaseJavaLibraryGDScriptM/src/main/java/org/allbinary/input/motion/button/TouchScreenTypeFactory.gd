# Generated Code Do Not Modify
# package org.allbinary.input.motion.button
class_name TouchScreenTypeFactory
extends JObject

const jinterfaces_TouchScreenTypeFactory = " "
const jclassname_TouchScreenTypeFactory = "org.allbinary.input.motion.button.TouchScreenTypeFactory"
static var instance = null
static func jget_instance():
    jclinit_TouchScreenTypeFactory()
    return instance
static func jset_instance(value):
    jclinit_TouchScreenTypeFactory()
    instance = value
    return value

static var jclinitstate_TouchScreenTypeFactory = false
static func jclinit_TouchScreenTypeFactory():
    if jclinitstate_TouchScreenTypeFactory:
        return
    jclinitstate_TouchScreenTypeFactory = true
    instance = TouchScreenTypeFactory.new().jinit_TouchScreenTypeFactory_0()

func jfields_TouchScreenTypeFactory():
    return self

func jinit_TouchScreenTypeFactory_0():
    jclinit_TouchScreenTypeFactory()
    super.jinit_JObject_0()
    self.jfields_TouchScreenTypeFactory()
    return self

static func getInstance_0():
    jclinit_TouchScreenTypeFactory()
    return TouchScreenTypeFactory.instance

func update_1(activity):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var touchScreenFactory = TouchScreenFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var touchScreenTypesFactory = TouchScreenTypesFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var configuration = activity.getResources_0().getConfiguration_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var touchScreen = configuration.touchscreen
    if (touchScreen == Configuration.TOUCHSCREEN_FINGER):
        touchScreenFactory.setTouchScreenType_1(touchScreenTypesFactory.FINGER)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not touchScreenFactory.isTouch_0()):
            PreLogUtil.put_3("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", self, commonStrings.PROCESS)
            if JThrowable.any_pending and JThrowable.pending != null: return
            touchScreenFactory.setTouch_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (touchScreen == Configuration.TOUCHSCREEN_STYLUS):
        touchScreenFactory.setTouchScreenType_1(touchScreenTypesFactory.STYLUS)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (not touchScreenFactory.isTouch_0()):
            PreLogUtil.put_3("Not Really Exception: This indicates that a touch screen does exist but is not API8 so we will try it", self, commonStrings.PROCESS)
            if JThrowable.any_pending and JThrowable.pending != null: return
            touchScreenFactory.setTouch_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (touchScreen == Configuration.TOUCHSCREEN_NOTOUCH):
        touchScreenFactory.setTouchScreenType_1(touchScreenTypesFactory.NOTOUCH)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif (touchScreen == Configuration.TOUCHSCREEN_UNDEFINED):
        touchScreenFactory.setTouchScreenType_1(touchScreenTypesFactory.UNDEFINED)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

