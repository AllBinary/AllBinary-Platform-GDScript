# Generated Code Do Not Modify
# package org.allbinary.android
class_name ViewSwapper
extends JObject

const jinterfaces_ViewSwapper = " "
const jclassname_ViewSwapper = "org.allbinary.android.ViewSwapper"
var rootViewId = 0
var activity = null
var currentMainViewId = (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
var mainViewArray = null
var topViewArray = null
static var NULL_VIEW_ARRAY = null
static func jget_NULL_VIEW_ARRAY():
    jclinit_ViewSwapper()
    return NULL_VIEW_ARRAY
static func jset_NULL_VIEW_ARRAY(value):
    jclinit_ViewSwapper()
    NULL_VIEW_ARRAY = value
    return value

static var jclinitstate_ViewSwapper = false
static func jclinit_ViewSwapper():
    if jclinitstate_ViewSwapper:
        return
    jclinitstate_ViewSwapper = true
    NULL_VIEW_ARRAY = J.jnewarray(0, null)

func jfields_ViewSwapper():
    self.mainViewArray = ViewSwapper.NULL_VIEW_ARRAY
    self.topViewArray = ViewSwapper.NULL_VIEW_ARRAY
    return self

func jinit_ViewSwapper_2(activity, rootViewId):
    jclinit_ViewSwapper()
    super.jinit_JObject_0()
    self.jfields_ViewSwapper()
    self.activity = activity
    self.rootViewId = rootViewId
    return self

func setMainViews_1(viewArray):
    self.mainViewArray = viewArray

func setTopViewArray_1(topViewArray):
    self.topViewArray = topViewArray

func setMainView_1(id):
    var viewGroup = self.activity.findViewById_1(self.rootViewId)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (id != self.currentMainViewId):
        if true:
            var index = 0
            while (index < J.jlen(self.topViewArray)):
                viewGroup.removeView_1(self.topViewArray[index])
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if true:
            var index = 0
            while (index < J.jlen(self.mainViewArray)):
                if (id != self.mainViewArray[index].getId_0()):
                    viewGroup.removeView_1(self.mainViewArray[index])
                    if JThrowable.any_pending and JThrowable.pending != null: return
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if true:
            var index = 0
            while (index < J.jlen(self.mainViewArray)):
                if (id == self.mainViewArray[index].getId_0()):
                    viewGroup.addView_1(self.mainViewArray[index])
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    self.currentMainViewId = id
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if true:
            var index = 0
            while (index < J.jlen(self.topViewArray)):
                viewGroup.addView_1(self.topViewArray[index])
                if JThrowable.any_pending and JThrowable.pending != null: return
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

