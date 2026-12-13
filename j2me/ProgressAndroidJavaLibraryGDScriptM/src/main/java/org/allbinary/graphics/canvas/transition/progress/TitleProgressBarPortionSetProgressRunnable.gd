# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
class_name TitleProgressBarPortionSetProgressRunnable
extends ProgressRunnable

const jinterfaces_TitleProgressBarPortionSetProgressRunnable = " "
const jclassname_TitleProgressBarPortionSetProgressRunnable = "org.allbinary.graphics.canvas.transition.progress.TitleProgressBarPortionSetProgressRunnable"
var logUtil = null

func jfields_TitleProgressBarPortionSetProgressRunnable():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TitleProgressBarPortionSetProgressRunnable_2(midletActivity, progressCanvas):
    super.jinit_ProgressRunnable_2(midletActivity, progressCanvas)
    self.jfields_TitleProgressBarPortionSetProgressRunnable()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func run_0():
    while true:
        var progressCanvas = self.progressCanvas
        self.midletActivity.onSetProgress_2(J.jd2i(((self.progressCanvas.getValue_0() + (self.progressCanvas.getMaxValue_0() / progressCanvas.getPortion_0())))), self.progressCanvas.getText_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

