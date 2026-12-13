# Generated Code Do Not Modify
# package org.allbinary.android.api16
class_name ActivityFractureUtilAPI16
extends ActivityFractureUtilAPI5

const jinterfaces_ActivityFractureUtilAPI16 = " "
const jclassname_ActivityFractureUtilAPI16 = "org.allbinary.android.api16.ActivityFractureUtilAPI16"
static var instance16 = null
static func jget_instance16():
    jclinit_ActivityFractureUtilAPI16()
    return instance16
static func jset_instance16(value):
    jclinit_ActivityFractureUtilAPI16()
    instance16 = value
    return value

static var jclinitstate_ActivityFractureUtilAPI16 = false
static func jclinit_ActivityFractureUtilAPI16():
    if jclinitstate_ActivityFractureUtilAPI16:
        return
    jclinitstate_ActivityFractureUtilAPI16 = true
    instance16 = ActivityFractureUtilAPI16.new().jinit_ActivityFractureUtilAPI16_0()

func jfields_ActivityFractureUtilAPI16():
    return self

func jinit_ActivityFractureUtilAPI16_0():
    jclinit_ActivityFractureUtilAPI16()
    super.jinit_ActivityFractureUtilAPI5_0()
    self.jfields_ActivityFractureUtilAPI16()
    return self

static func getInstance_0():
    jclinit_ActivityFractureUtilAPI16()
    return ActivityFractureUtilAPI16.instance16

func setFullScreen_1(activity):
    var decorView = activity.getWindow_0().getDecorView_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var visibility = (View.SYSTEM_UI_FLAG_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_FULLSCREEN)
    decorView.setSystemUiVisibility_1(visibility)
    if JThrowable.any_pending and JThrowable.pending != null: return

