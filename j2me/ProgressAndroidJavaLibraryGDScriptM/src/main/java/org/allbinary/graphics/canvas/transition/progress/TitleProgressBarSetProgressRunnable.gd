# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
class_name TitleProgressBarSetProgressRunnable
extends ProgressRunnable

const jinterfaces_TitleProgressBarSetProgressRunnable = " "
const jclassname_TitleProgressBarSetProgressRunnable = "org.allbinary.graphics.canvas.transition.progress.TitleProgressBarSetProgressRunnable"
var logUtil = null

func jfields_TitleProgressBarSetProgressRunnable():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TitleProgressBarSetProgressRunnable_2(midletActivity, progressCanvas):
    super.jinit_ProgressRunnable_2(midletActivity, progressCanvas)
    self.jfields_TitleProgressBarSetProgressRunnable()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func run_0():
    while true:
        self.midletActivity.onSetProgress_2(J.jd2i(self.progressCanvas.getValue_0()), self.progressCanvas.getText_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

