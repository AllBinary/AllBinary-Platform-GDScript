# Generated Code Do Not Modify
# package org.allbinary.android.api5
class_name ActivityFractureUtilAPI5
extends ActivityFractureUtilAPI1

const jinterfaces_ActivityFractureUtilAPI5 = " "
const jclassname_ActivityFractureUtilAPI5 = "org.allbinary.android.api5.ActivityFractureUtilAPI5"
var FEATURE_TOUCHSCREEN_MULTITOUCH = "android.hardware.touchscreen.multitouch"
var FEATURE_TOUCHSCREEN = "android.hardware.touchscreen"
var FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT = "android.hardware.touchscreen.multitouch.distinct"
static var instance5 = null
static func jget_instance5():
    jclinit_ActivityFractureUtilAPI5()
    return instance5
static func jset_instance5(value):
    jclinit_ActivityFractureUtilAPI5()
    instance5 = value
    return value

static var jclinitstate_ActivityFractureUtilAPI5 = false
static func jclinit_ActivityFractureUtilAPI5():
    if jclinitstate_ActivityFractureUtilAPI5:
        return
    jclinitstate_ActivityFractureUtilAPI5 = true
    instance5 = ActivityFractureUtilAPI5.new().jinit_ActivityFractureUtilAPI5_0()

func jfields_ActivityFractureUtilAPI5():
    return self

func jinit_ActivityFractureUtilAPI5_0():
    jclinit_ActivityFractureUtilAPI5()
    super.jinit_ActivityFractureUtilAPI1_0()
    self.jfields_ActivityFractureUtilAPI5()
    return self

static func getInstance_0():
    jclinit_ActivityFractureUtilAPI5()
    return ActivityFractureUtilAPI5.instance5

func process_1(activity):
    var touchScreenFactory = TouchScreenFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var touchScreenTypeFactory = TouchScreenTypeFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    touchScreenFactory.setTouch_1(isTouch_1(activity))
    if JThrowable.any_pending and JThrowable.pending != null: return
    touchScreenFactory.setMultiTouch_1(isMultiTouch_1(activity))
    if JThrowable.any_pending and JThrowable.pending != null: return
    touchScreenFactory.setMultiTouchDistinct_1(isMultiTouchDistinct_1(activity))
    if JThrowable.any_pending and JThrowable.pending != null: return
    touchScreenTypeFactory.update_1(activity)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    PreLogUtil.put_3(J.d_toString_0(touchScreenFactory), self, commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isTouch_1(activity):
    return isFeature_2(activity, self.FEATURE_TOUCHSCREEN)

func isMultiTouch_1(activity):
    return isFeature_2(activity, self.FEATURE_TOUCHSCREEN_MULTITOUCH)

func isMultiTouchDistinct_1(activity):
    return isFeature_2(activity, self.FEATURE_TOUCHSCREEN_MULTITOUCH_DISTINCT)

func isFeature_2(activity, property):
    return activity.getPackageManager_0().hasSystemFeature_1(property)

