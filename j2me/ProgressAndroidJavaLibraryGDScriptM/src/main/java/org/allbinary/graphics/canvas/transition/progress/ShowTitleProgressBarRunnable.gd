# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
class_name ShowTitleProgressBarRunnable
extends ProgressRunnable

const jinterfaces_ShowTitleProgressBarRunnable = " "
const jclassname_ShowTitleProgressBarRunnable = "org.allbinary.graphics.canvas.transition.progress.ShowTitleProgressBarRunnable"
var logUtil = null
var FADE_IN_HALF = null

func jfields_ShowTitleProgressBarRunnable():
    self.logUtil = LogUtil.getInstance_0()
    self.FADE_IN_HALF = [TransistionTypes.getInstance_0().FADE_IN_TO_HALF_ALPHA, TransistionTypes.getInstance_0().FADE_IN_FROM_HALF_ALPHA]
    return self

func jinit_ShowTitleProgressBarRunnable_2(midletActivity, progressCanvas):
    super.jinit_ProgressRunnable_2(midletActivity, progressCanvas)
    self.jfields_ShowTitleProgressBarRunnable()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func run_0():
    while true:
        self.midletActivity.onShowProgress_2(false, self.FADE_IN_HALF)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

