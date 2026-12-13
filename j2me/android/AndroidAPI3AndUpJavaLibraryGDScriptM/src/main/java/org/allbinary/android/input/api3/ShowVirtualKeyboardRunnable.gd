# Generated Code Do Not Modify
# package org.allbinary.android.input.api3
class_name ShowVirtualKeyboardRunnable
extends JObject

const jinterfaces_ShowVirtualKeyboardRunnable = " Runnable "
const jclassname_ShowVirtualKeyboardRunnable = "org.allbinary.android.input.api3.ShowVirtualKeyboardRunnable"
var logUtil = null
var activity = null

func jfields_ShowVirtualKeyboardRunnable():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ShowVirtualKeyboardRunnable_1(activity):
    super.jinit_JObject_0()
    self.jfields_ShowVirtualKeyboardRunnable()
    self.activity = activity
    return self

func run_0():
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
        inputMethodManager.toggleSoftInputFromWindow_3(view.getWindowToken_0(), InputMethodManager.SHOW_FORCED, 0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

