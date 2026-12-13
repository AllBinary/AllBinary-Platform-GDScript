# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name PlatformKeyFactory
extends JObject

const jinterfaces_PlatformKeyFactory = " "
const jclassname_PlatformKeyFactory = "org.allbinary.game.input.PlatformKeyFactory"
var androidKeyFactory = null
static var instance = null
static func jget_instance():
    jclinit_PlatformKeyFactory()
    return instance
static func jset_instance(value):
    jclinit_PlatformKeyFactory()
    instance = value
    return value

static var jclinitstate_PlatformKeyFactory = false
static func jclinit_PlatformKeyFactory():
    if jclinitstate_PlatformKeyFactory:
        return
    jclinitstate_PlatformKeyFactory = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_PlatformKeyFactory():
    self.androidKeyFactory = ActivityFractureControllerUtilFactory.getInstance_0()
    return self

func jinit_PlatformKeyFactory_0():
    jclinit_PlatformKeyFactory()
    super.jinit_JObject_0()
    self.jfields_PlatformKeyFactory()
    return self

static func getInstance_0():
    jclinit_PlatformKeyFactory()
    if J.jsame(PlatformKeyFactory.instance, NullUtil.getInstance_0().NULL_OBJECT):
        PlatformKeyFactory.instance = PlatformKeyFactory.new().jinit_PlatformKeyFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return PlatformKeyFactory.instance

func getString_1(keyCode):
    return AndroidGameKey.getString_1(keyCode)

func isSubmission_1(input):
    return self.androidKeyFactory.isSubmission_1(input)

func isDelete_1(input):
    return self.androidKeyFactory.isDelete_1(input)

func isBackSpace_1(input):
    return self.androidKeyFactory.isBackSpace_1(input)

func isLeft_1(input):
    return self.androidKeyFactory.isLeft_1(input)

func isRight_1(input):
    return self.androidKeyFactory.isRight_1(input)

func isUp_1(input):
    return self.androidKeyFactory.isUp_1(input)

func isDown_1(input):
    return self.androidKeyFactory.isDown_1(input)

func isEnter_1(input):
    return self.androidKeyFactory.isEnter_1(input)

