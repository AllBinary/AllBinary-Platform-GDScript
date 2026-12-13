# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
class_name GameInputMotionEventProcessorFactory
extends JObject

const jinterfaces_GameInputMotionEventProcessorFactory = " "
const jclassname_GameInputMotionEventProcessorFactory = "org.allbinary.android.input.motion.GameInputMotionEventProcessorFactory"

func jfields_GameInputMotionEventProcessorFactory():
    return self

func jinit_GameInputMotionEventProcessorFactory_0():
    super.jinit_JObject_0()
    self.jfields_GameInputMotionEventProcessorFactory()
    return self

static func getInstance_0():
    var SDK_VERSION = AndroidInfoFactory.getInstance_0().getVersion_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (SDK_VERSION <= 4):
        return GameInputMotionEventProcessorAPI1.getInstance_0()
    else:
        return GameInputMotionEventProcessorAPI5.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

