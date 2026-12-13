# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
class_name GameInputMotionInfoFactory
extends JObject

const jinterfaces_GameInputMotionInfoFactory = " "
const jclassname_GameInputMotionInfoFactory = "org.allbinary.android.input.motion.GameInputMotionInfoFactory"

func jfields_GameInputMotionInfoFactory():
    return self

func jinit_GameInputMotionInfoFactory_0():
    super.jinit_JObject_0()
    self.jfields_GameInputMotionInfoFactory()
    return self

static func getInstance_0():
    var SDK_VERSION = AndroidInfoFactory.getInstance_0().getVersion_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (SDK_VERSION <= 4):
        return GameInputMotionInfoAPI1.getInstance_0()
    else:
        return GameInputMotionInfoAPI5.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

