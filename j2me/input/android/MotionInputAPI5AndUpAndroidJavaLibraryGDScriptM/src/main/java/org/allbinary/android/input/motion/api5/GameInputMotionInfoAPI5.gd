# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.api5
class_name GameInputMotionInfoAPI5
extends GameInputMotionInfo

const jinterfaces_GameInputMotionInfoAPI5 = " "
const jclassname_GameInputMotionInfoAPI5 = "org.allbinary.android.input.motion.api5.GameInputMotionInfoAPI5"
static var instance = null
static func jget_instance():
    jclinit_GameInputMotionInfoAPI5()
    return instance
static func jset_instance(value):
    jclinit_GameInputMotionInfoAPI5()
    instance = value
    return value

static var jclinitstate_GameInputMotionInfoAPI5 = false
static func jclinit_GameInputMotionInfoAPI5():
    if jclinitstate_GameInputMotionInfoAPI5:
        return
    jclinitstate_GameInputMotionInfoAPI5 = true
    instance = GameInputMotionInfoAPI5.new().jinit_GameInputMotionInfoAPI5_0()

func jfields_GameInputMotionInfoAPI5():
    return self

static func getInstance_0():
    jclinit_GameInputMotionInfoAPI5()
    return GameInputMotionInfoAPI5.instance

func jinit_GameInputMotionInfoAPI5_0():
    jclinit_GameInputMotionInfoAPI5()
    super.jinit_GameInputMotionInfo_2(Integer.MAX_VALUE, 10)
    self.jfields_GameInputMotionInfoAPI5()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

