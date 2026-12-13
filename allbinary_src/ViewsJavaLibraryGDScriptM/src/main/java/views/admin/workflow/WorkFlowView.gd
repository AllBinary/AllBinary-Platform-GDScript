# Generated Code Do Not Modify
# package views.admin.workflow
class_name WorkFlowView
extends HttpStoreComponentView

const jinterfaces_WorkFlowView = " DomNodeInterface "
const jclassname_WorkFlowView = "views.admin.workflow.WorkFlowView"
var logUtil = null
var workFlowInterface = null

func jfields_WorkFlowView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_WorkFlowView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_WorkFlowView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    while true:
        return J.jnil()
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "toXmlNode()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67744 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67744
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

