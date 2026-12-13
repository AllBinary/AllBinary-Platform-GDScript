# Generated Code Do Not Modify
# package org.allbinary.android.input.motion.api1
class_name GameInputMotionInfoAPI1
extends GameInputMotionInfo

const jinterfaces_GameInputMotionInfoAPI1 = " "
const jclassname_GameInputMotionInfoAPI1 = "org.allbinary.android.input.motion.api1.GameInputMotionInfoAPI1"
static var instance = null
static func jget_instance():
    jclinit_GameInputMotionInfoAPI1()
    return instance
static func jset_instance(value):
    jclinit_GameInputMotionInfoAPI1()
    instance = value
    return value

static var jclinitstate_GameInputMotionInfoAPI1 = false
static func jclinit_GameInputMotionInfoAPI1():
    if jclinitstate_GameInputMotionInfoAPI1:
        return
    jclinitstate_GameInputMotionInfoAPI1 = true
    instance = GameInputMotionInfoAPI1.new().jinit_GameInputMotionInfoAPI1_0()

func jfields_GameInputMotionInfoAPI1():
    return self

static func getInstance_0():
    jclinit_GameInputMotionInfoAPI1()
    return GameInputMotionInfoAPI1.instance

func jinit_GameInputMotionInfoAPI1_0():
    jclinit_GameInputMotionInfoAPI1()
    super.jinit_GameInputMotionInfo_2(4, 1)
    self.jfields_GameInputMotionInfoAPI1()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

