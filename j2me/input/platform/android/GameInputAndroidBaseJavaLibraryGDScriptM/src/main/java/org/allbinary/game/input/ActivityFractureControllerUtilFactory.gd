# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name ActivityFractureControllerUtilFactory
extends JObject

const jinterfaces_ActivityFractureControllerUtilFactory = " "
const jclassname_ActivityFractureControllerUtilFactory = "org.allbinary.game.input.ActivityFractureControllerUtilFactory"

func jfields_ActivityFractureControllerUtilFactory():
    return self

func jinit_ActivityFractureControllerUtilFactory_0():
    super.jinit_JObject_0()
    self.jfields_ActivityFractureControllerUtilFactory()
    return self

static func getInstance_0():
    var SDK_VERSION = AndroidInfoFactory.getInstance_0().getVersion_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (SDK_VERSION <= 8):
        return AndroidAPI1KeyFactory.getInstance_0()
    elif (SDK_VERSION <= 11):
        return AndroidAPI9KeyFactory.getInstance_0()
    else:
        return AndroidAPI12KeyFactory.getAPI12Instance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

