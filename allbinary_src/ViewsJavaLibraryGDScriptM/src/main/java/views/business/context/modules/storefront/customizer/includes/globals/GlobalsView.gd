# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.globals
class_name GlobalsView
extends HttpStoreComponentView

const jinterfaces_GlobalsView = " DomNodeInterface "
const jclassname_GlobalsView = "views.business.context.modules.storefront.customizer.includes.globals.GlobalsView"
var logUtil = null
var globalsValidation = null

func jfields_GlobalsView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GlobalsView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_GlobalsView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.globalsValidation = GlobalsValidation.new().jinit_GlobalsValidation_1(getWeblisketSession_0().getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self.globalsValidation)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toXmlNode_1(document):
    while true:
        var jreturnN67604 = self.globalsValidation.toXmlNode_1(document)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67604
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "toXmlNode", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67890 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67890
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

