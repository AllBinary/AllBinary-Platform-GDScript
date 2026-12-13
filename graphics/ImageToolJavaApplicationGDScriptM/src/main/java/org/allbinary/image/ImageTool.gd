# Generated Code Do Not Modify
# package org.allbinary.image
class_name ImageTool
extends JObject

const jinterfaces_ImageTool = " "
const jclassname_ImageTool = "org.allbinary.image.ImageTool"
var logUtil = null

func jfields_ImageTool():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ImageTool_0():
    super.jinit_JObject_0()
    self.jfields_ImageTool()
    pass
    return self

static func main_1(args):
    EventQueue.invokeLater_1(ImageTool.JAnon1.jnew(null).jinit_ARunnable_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon1 extends ARunnable:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        return self
    
    func run_0():
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            logUtil.putF_3(commonStrings.START, self, commonStrings.RUN)
            if JThrowable.any_pending and JThrowable.pending != null: break
            ImageToolJFrame.new().jinit_ImageToolJFrame_0().setVisible_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

