# Generated Code Do Not Modify
# package views.admin.workflow
class_name WorkFlowsView
extends HttpStoreComponentView

const jinterfaces_WorkFlowsView = " DomNodeInterface "
const jclassname_WorkFlowsView = "views.admin.workflow.WorkFlowsView"
var logUtil = null
var workFlowsVector = null

func jfields_WorkFlowsView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_WorkFlowsView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_WorkFlowsView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.workFlowsVector = WorkFlowEntityFactory.getInstance_0().create2_0().get_1(getWeblisketSession_0().getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67776 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67776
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

func toXmlNode_1(document):
    while true:
        var node = document.createElement_1(WorkFlowData.getInstance_0().WORKFLOWS)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = self.workFlowsVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var workFlowInterface = self.workFlowsVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return node
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "toXmlNode()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

