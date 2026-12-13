# Generated Code Do Not Modify
# package org.allbinary.graphics.canvas.transition.progress
class_name AndroidTitleProgressBar
extends ProgressCanvas

const jinterfaces_AndroidTitleProgressBar = " "
const jclassname_AndroidTitleProgressBar = "org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar"
var showTitleProgressBarRunnable = null
var dismissTitleProgressBarRunnable = null
var progressDialogPortionSetProgressRunnable = null
var progressDialogSetProgressRunnable = null
var progressActivity = null
var portion = 0

func jfields_AndroidTitleProgressBar():
    self.showTitleProgressBarRunnable = ShowTitleProgressBarRunnable.jnew(self).jinit_ShowTitleProgressBarRunnable_1(self)
    self.dismissTitleProgressBarRunnable = DismissTitleProgressBarRunnable.jnew(self).jinit_DismissTitleProgressBarRunnable_1(self)
    self.progressDialogPortionSetProgressRunnable = TitleProgressBarPortionSetProgressRunnable.jnew(self).jinit_TitleProgressBarPortionSetProgressRunnable_1(self)
    self.progressDialogSetProgressRunnable = TitleProgressBarSetProgressRunnable.jnew(self).jinit_TitleProgressBarSetProgressRunnable_1(self)
    self.progressActivity = NullProgressActivity.NULL_PROGRESS_ACTIVITY
    return self

func jinit_AndroidTitleProgressBar_3(title, backgroundBasicColor, foregroundBasicColor):
    super.jinit_ProgressCanvas_3(title, backgroundBasicColor, foregroundBasicColor)
    self.jfields_AndroidTitleProgressBar()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_1(activity):
    self.progressActivity = activity

func isInitialized_0():
    if not J.jsame(self.progressActivity, NullProgressActivity.NULL_PROGRESS_ACTIVITY):
        return true
    else:
        return false

func start_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.START_METHOD_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.start_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.progressActivity.runOnUiThread_1(self.showTitleProgressBarRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.START_METHOD_NAME, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func end_0():
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.END_METHOD_NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.progressActivity.runOnUiThread_1(self.dismissTitleProgressBarRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        super.end_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.END_METHOD_NAME, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func addPortion_3(value, text, index):
    while true:
        super.addPortion_3(value, text, index)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.portion = value
        self.progressActivity.runOnUiThread_1(self.progressDialogPortionSetProgressRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func addNormalPortion_2(value, text):
    while true:
        super.addNormalPortion_2(value, text)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.portion = value
        self.progressActivity.runOnUiThread_1(self.progressDialogPortionSetProgressRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.ADD_PORTION, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setValue_1(value):
    while true:
        super.setValue_1(value)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.progressActivity.runOnUiThread_1(self.progressDialogSetProgressRunnable)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setValue", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func waitUntilDisplayed_0():
    pass

func paint_1(graphics):
    pass
class TitleProgressBarSetProgressRunnable extends JObject:
    const jinterfaces_TitleProgressBarSetProgressRunnable = " Runnable "
    const jclassname_TitleProgressBarSetProgressRunnable = "org.allbinary.graphics.canvas.transition.progress.TitleProgressBarSetProgressRunnable"
    var jouter = null
    static func jnew(o):
        var r = TitleProgressBarSetProgressRunnable.new()
        r.jouter = o
        return r
    var androidTitleProgressBar = null
    
    func jfields_TitleProgressBarSetProgressRunnable():
        return self
    
    func jinit_TitleProgressBarSetProgressRunnable_1(androidTitleProgressBar):
        super.jinit_JObject_0()
        self.jfields_TitleProgressBarSetProgressRunnable()
        self.androidTitleProgressBar = androidTitleProgressBar
        return self
    
    func run_0():
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            var value = J.jd2i(self.androidTitleProgressBar.getValue_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.androidTitleProgressBar.progressActivity.onTitleProgressBarSetProgress_1(value)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
class TitleProgressBarPortionSetProgressRunnable extends JObject:
    const jinterfaces_TitleProgressBarPortionSetProgressRunnable = " Runnable "
    const jclassname_TitleProgressBarPortionSetProgressRunnable = "org.allbinary.graphics.canvas.transition.progress.TitleProgressBarPortionSetProgressRunnable"
    var jouter = null
    static func jnew(o):
        var r = TitleProgressBarPortionSetProgressRunnable.new()
        r.jouter = o
        return r
    var androidTitleProgressBar = null
    
    func jfields_TitleProgressBarPortionSetProgressRunnable():
        return self
    
    func jinit_TitleProgressBarPortionSetProgressRunnable_1(androidTitleProgressBar):
        super.jinit_JObject_0()
        self.jfields_TitleProgressBarPortionSetProgressRunnable()
        self.androidTitleProgressBar = androidTitleProgressBar
        return self
    
    func run_0():
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            var value = J.jd2i(((self.androidTitleProgressBar.getValue_0() + (self.androidTitleProgressBar.getMaxValue_0() / self.androidTitleProgressBar.portion))))
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.androidTitleProgressBar.progressActivity.onTitleProgressBarSetProgress_1(value)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
class ShowTitleProgressBarRunnable extends JObject:
    const jinterfaces_ShowTitleProgressBarRunnable = " Runnable "
    const jclassname_ShowTitleProgressBarRunnable = "org.allbinary.graphics.canvas.transition.progress.ShowTitleProgressBarRunnable"
    var jouter = null
    static func jnew(o):
        var r = ShowTitleProgressBarRunnable.new()
        r.jouter = o
        return r
    var androidTitleProgressBar = null
    
    func jfields_ShowTitleProgressBarRunnable():
        return self
    
    func jinit_ShowTitleProgressBarRunnable_1(androidTitleProgressBar):
        super.jinit_JObject_0()
        self.jfields_ShowTitleProgressBarRunnable()
        self.androidTitleProgressBar = androidTitleProgressBar
        return self
    
    func run_0():
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            var maxValue = J.jd2i(self.androidTitleProgressBar.getMaxValue_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.androidTitleProgressBar.progressActivity.onShowTitleProgressBar_2(maxValue, false)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
class DismissTitleProgressBarRunnable extends JObject:
    const jinterfaces_DismissTitleProgressBarRunnable = " Runnable "
    const jclassname_DismissTitleProgressBarRunnable = "org.allbinary.graphics.canvas.transition.progress.DismissTitleProgressBarRunnable"
    var jouter = null
    static func jnew(o):
        var r = DismissTitleProgressBarRunnable.new()
        r.jouter = o
        return r
    var androidTitleProgressBar = null
    
    func jfields_DismissTitleProgressBarRunnable():
        return self
    
    func jinit_DismissTitleProgressBarRunnable_1(androidTitleProgressBar):
        super.jinit_JObject_0()
        self.jfields_DismissTitleProgressBarRunnable()
        self.androidTitleProgressBar = androidTitleProgressBar
        return self
    
    func run_0():
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            self.androidTitleProgressBar.progressActivity.onDismissTitleProgressBar_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

