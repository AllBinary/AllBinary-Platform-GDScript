# Generated Code Do Not Modify
# package org.allbinary.android
class_name ToastUtil
extends JObject

const jinterfaces_ToastUtil = " "
const jclassname_ToastUtil = "org.allbinary.android.ToastUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_ToastUtil()
    return instance
static func jset_instance(value):
    jclinit_ToastUtil()
    instance = value
    return value

static var jclinitstate_ToastUtil = false
static func jclinit_ToastUtil():
    if jclinitstate_ToastUtil:
        return
    jclinitstate_ToastUtil = true
    instance = ToastUtil.new().jinit_ToastUtil_0()

func jfields_ToastUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ToastUtil_0():
    jclinit_ToastUtil()
    super.jinit_JObject_0()
    self.jfields_ToastUtil()
    return self

static func getInstance_0():
    jclinit_ToastUtil()
    return ToastUtil.instance

func makeToast_4(view, context, message, time):
    view.post_1(MakeToast.new().jinit_MakeToast_3(context, message, time))
    if JThrowable.any_pending and JThrowable.pending != null: return
class MakeToast extends JObject:
    const jinterfaces_MakeToast = " Runnable "
    const jclassname_MakeToast = "org.allbinary.android.MakeToast"
    var context = null
    var string = null
    var time = 0
    
    func jfields_MakeToast():
        return self
    
    func jinit_MakeToast_3(context, string, time):
        super.jinit_JObject_0()
        self.jfields_MakeToast()
        self.context = context
        self.string = string
        self.time = time
        return self
    
    func run_0():
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            Toast.makeText_3(self.context, self.string, self.time).show_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

