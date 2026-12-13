# Generated Code Do Not Modify
# package org.allbinary.android.api30
class_name ActivityFractureUtilAPI30
extends ActivityFractureUtilAPI5

const jinterfaces_ActivityFractureUtilAPI30 = " "
const jclassname_ActivityFractureUtilAPI30 = "org.allbinary.android.api30.ActivityFractureUtilAPI30"
static var instance30 = null
static func jget_instance30():
    jclinit_ActivityFractureUtilAPI30()
    return instance30
static func jset_instance30(value):
    jclinit_ActivityFractureUtilAPI30()
    instance30 = value
    return value

static var jclinitstate_ActivityFractureUtilAPI30 = false
static func jclinit_ActivityFractureUtilAPI30():
    if jclinitstate_ActivityFractureUtilAPI30:
        return
    jclinitstate_ActivityFractureUtilAPI30 = true
    instance30 = ActivityFractureUtilAPI30.new().jinit_ActivityFractureUtilAPI30_0()

func jfields_ActivityFractureUtilAPI30():
    return self

func jinit_ActivityFractureUtilAPI30_0():
    jclinit_ActivityFractureUtilAPI30()
    super.jinit_ActivityFractureUtilAPI5_0()
    self.jfields_ActivityFractureUtilAPI30()
    return self

static func getInstance_0():
    jclinit_ActivityFractureUtilAPI30()
    return ActivityFractureUtilAPI30.instance30

func setFullScreen_1(activity):
    var window = activity.getWindow_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var windowInsetsController = WindowCompat.getInsetsController_2(window, window.getDecorView_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    windowInsetsController.hide_1(WindowInsetsCompat.Type.systemBars_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    windowInsetsController.setSystemBarsBehavior_1(WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE)
    if JThrowable.any_pending and JThrowable.pending != null: return

