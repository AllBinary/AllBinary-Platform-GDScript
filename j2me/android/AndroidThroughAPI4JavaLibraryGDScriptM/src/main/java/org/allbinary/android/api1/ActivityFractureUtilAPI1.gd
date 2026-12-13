# Generated Code Do Not Modify
# package org.allbinary.android.api1
class_name ActivityFractureUtilAPI1
extends ActivityFractureUtil

const jinterfaces_ActivityFractureUtilAPI1 = " "
const jclassname_ActivityFractureUtilAPI1 = "org.allbinary.android.api1.ActivityFractureUtilAPI1"
static var instance = null
static func jget_instance():
    jclinit_ActivityFractureUtilAPI1()
    return instance
static func jset_instance(value):
    jclinit_ActivityFractureUtilAPI1()
    instance = value
    return value

static var jclinitstate_ActivityFractureUtilAPI1 = false
static func jclinit_ActivityFractureUtilAPI1():
    if jclinitstate_ActivityFractureUtilAPI1:
        return
    jclinitstate_ActivityFractureUtilAPI1 = true
    instance = ActivityFractureUtilAPI1.new().jinit_ActivityFractureUtilAPI1_0()

func jfields_ActivityFractureUtilAPI1():
    return self

func jinit_ActivityFractureUtilAPI1_0():
    jclinit_ActivityFractureUtilAPI1()
    super.jinit_ActivityFractureUtil_0()
    self.jfields_ActivityFractureUtilAPI1()
    return self

static func getInstance_0():
    jclinit_ActivityFractureUtilAPI1()
    return ActivityFractureUtilAPI1.instance

func process_1(activity):
    pass

func setFullScreen_1(activity):
    activity.getWindow_0().setFlags_2(WindowManager.LayoutParams.FLAG_FULLSCREEN, WindowManager.LayoutParams.FLAG_FULLSCREEN)
    if JThrowable.any_pending and JThrowable.pending != null: return

