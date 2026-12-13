# Generated Code Do Not Modify
# package org.allbinary.android.api19
class_name ActivityFractureUtilAPI19
extends ActivityFractureUtilAPI5

const jinterfaces_ActivityFractureUtilAPI19 = " "
const jclassname_ActivityFractureUtilAPI19 = "org.allbinary.android.api19.ActivityFractureUtilAPI19"
static var instance19 = null
static func jget_instance19():
    jclinit_ActivityFractureUtilAPI19()
    return instance19
static func jset_instance19(value):
    jclinit_ActivityFractureUtilAPI19()
    instance19 = value
    return value

static var jclinitstate_ActivityFractureUtilAPI19 = false
static func jclinit_ActivityFractureUtilAPI19():
    if jclinitstate_ActivityFractureUtilAPI19:
        return
    jclinitstate_ActivityFractureUtilAPI19 = true
    instance19 = ActivityFractureUtilAPI19.new().jinit_ActivityFractureUtilAPI19_0()

func jfields_ActivityFractureUtilAPI19():
    return self

func jinit_ActivityFractureUtilAPI19_0():
    jclinit_ActivityFractureUtilAPI19()
    super.jinit_ActivityFractureUtilAPI5_0()
    self.jfields_ActivityFractureUtilAPI19()
    return self

static func getInstance_0():
    jclinit_ActivityFractureUtilAPI19()
    return ActivityFractureUtilAPI19.instance19

func setFullScreen_1(activity):
    var decorView = activity.getWindow_0().getDecorView_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var visibility = ((View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION) | View.SYSTEM_UI_FLAG_FULLSCREEN)
    decorView.setSystemUiVisibility_1(visibility)
    if JThrowable.any_pending and JThrowable.pending != null: return

