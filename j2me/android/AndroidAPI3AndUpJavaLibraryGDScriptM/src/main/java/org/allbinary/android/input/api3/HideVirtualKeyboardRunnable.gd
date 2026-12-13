# Generated Code Do Not Modify
# package org.allbinary.android.input.api3
class_name HideVirtualKeyboardRunnable
extends JObject

const jinterfaces_HideVirtualKeyboardRunnable = " Runnable "
const jclassname_HideVirtualKeyboardRunnable = "org.allbinary.android.input.api3.HideVirtualKeyboardRunnable"
var logUtil = null
var activity = null

func jfields_HideVirtualKeyboardRunnable():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_HideVirtualKeyboardRunnable_1(activity):
    super.jinit_JObject_0()
    self.jfields_HideVirtualKeyboardRunnable()
    self.activity = activity
    return self

func run_0():
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    while true:
        var inputMethodManager = self.activity.getSystemService_1(Context.INPUT_METHOD_SERVICE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var viewCompositeInterface = self.activity
        if (viewCompositeInterface == null):
            ForcedLogUtil.log_2("Activity Null", self)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var view = viewCompositeInterface.getView_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (view.getWindowToken_0() == null):
            self.logUtil.putF_3("Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window", self, commonStrings.RUN)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return
        if JThrowable.any_pending and JThrowable.pending != null: break
        var token = view.getWindowToken_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        inputMethodManager.hideSoftInputFromWindow_2(token, 0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

