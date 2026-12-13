# Generated Code Do Not Modify
# package views.generic.address.billing
class_name BillingAddressView
extends HttpStoreComponentView

const jinterfaces_BillingAddressView = " DomNodeInterface "
const jclassname_BillingAddressView = "views.generic.address.billing.BillingAddressView"
var logUtil = null
var request = null
var streetAddress = null

func jfields_BillingAddressView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BillingAddressView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_BillingAddressView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.request = getPageContext_0().getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getRequest_0():
    return self.request

func toXmlNode_1(document):
    while true:
        var formNode = document.createElement_1(StreetAddressData.FORM)
        if JThrowable.any_pending and JThrowable.pending != null: break
        formNode.appendChild_1(self.streetAddress.toXmlNode_1(document))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return formNode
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

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addDomNodeInterface_1(StatesView.new().jinit_StatesView_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68134 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68134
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

