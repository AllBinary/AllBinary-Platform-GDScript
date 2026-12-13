# Generated Code Do Not Modify
# package views.business.context.modules.storefront.customizer.hedges.header
class_name TopBarView
extends HttpStoreComponentView

const jinterfaces_TopBarView = " DomNodeInterface "
const jclassname_TopBarView = "views.business.context.modules.storefront.customizer.hedges.header.TopBarView"
var logUtil = null
var heading = null

func jfields_TopBarView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TopBarView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_TopBarView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toXmlNode_1(document):
    while true:
        var jreturnN67542 = self.heading.toXmlNode_1(document)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67542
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
        var jreturnN67828 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67828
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

