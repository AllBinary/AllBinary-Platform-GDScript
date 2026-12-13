# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
class_name DismissTitleProgressBarRunnable
extends ProgressRunnable

const jinterfaces_DismissTitleProgressBarRunnable = " "
const jclassname_DismissTitleProgressBarRunnable = "org.allbinary.graphics.canvas.transition.progress.DismissTitleProgressBarRunnable"
var logUtil = null
var ZOOM_OUT_AND_IN = null

func jfields_DismissTitleProgressBarRunnable():
    self.logUtil = LogUtil.getInstance_0()
    self.ZOOM_OUT_AND_IN = [TransistionTypes.getInstance_0().ZOOM_OUT, TransistionTypes.getInstance_0().ZOOM_IN]
    return self

func jinit_DismissTitleProgressBarRunnable_2(midletActivity, progressCanvas):
    super.jinit_ProgressRunnable_2(midletActivity, progressCanvas)
    self.jfields_DismissTitleProgressBarRunnable()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func run_0():
    while true:
        self.midletActivity.onDismissProgress_1(self.ZOOM_OUT_AND_IN)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

