# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
class_name ActivityFractureInputUtilFactory
extends JObject

const jinterfaces_ActivityFractureInputUtilFactory = " "
const jclassname_ActivityFractureInputUtilFactory = "org.allbinary.android.input.motion.ActivityFractureInputUtilFactory"

func jfields_ActivityFractureInputUtilFactory():
    return self

func jinit_ActivityFractureInputUtilFactory_0():
    super.jinit_JObject_0()
    self.jfields_ActivityFractureInputUtilFactory()
    return self

static func getInstance_0():
    var SDK_VERSION = AndroidInfoFactory.getInstance_0().getVersion_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (SDK_VERSION <= 4):
        return ActivityFractureUtilAPI1.getInstance_0()
    elif (SDK_VERSION <= 15):
        return ActivityFractureUtilAPI5.getInstance_0()
    elif (SDK_VERSION <= 16):
        return ActivityFractureUtilAPI16.getInstance_0()
    else:
        return ActivityFractureUtilAPI19.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

