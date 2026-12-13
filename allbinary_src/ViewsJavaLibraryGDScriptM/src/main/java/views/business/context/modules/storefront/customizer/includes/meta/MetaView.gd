# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.includes.meta
class_name MetaView
extends HttpStoreComponentView

const jinterfaces_MetaView = " DomNodeInterface "
const jclassname_MetaView = "views.business.context.modules.storefront.customizer.includes.meta.MetaView"
var logUtil = null
var metasValidation = null

func jfields_MetaView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_MetaView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_MetaView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.metasValidation = MetasValidation.new().jinit_MetasValidation_1(getWeblisketSession_0().getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self.metasValidation)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toXmlNode_1(document):
    while true:
        var jreturnN67604 = self.metasValidation.toXmlNode_1(document)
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

