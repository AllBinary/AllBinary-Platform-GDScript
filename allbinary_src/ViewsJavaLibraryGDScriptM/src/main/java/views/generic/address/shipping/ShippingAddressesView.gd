# Generated Code Do Not Modify
# package views.generic.address.shipping
class_name ShippingAddressesView
extends HttpStoreComponentView

const jinterfaces_ShippingAddressesView = " DomNodeInterface "
const jclassname_ShippingAddressesView = "views.generic.address.shipping.ShippingAddressesView"
var logUtil = null
var request = null
var streetAddressList = null

func jfields_ShippingAddressesView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ShippingAddressesView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_ShippingAddressesView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var httpTransformInfoInterface = getTransformInfoInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.request = httpTransformInfoInterface.getPageContext_0().getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getRequest_0():
    return self.request

func toXmlNode_1(document):
    while true:
        var billingAddressesNode = document.createElement_1(ShippingAddressData.MULTIPLE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = self.streetAddressList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var streetAddress = self.streetAddressList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                billingAddressesNode.appendChild_1(streetAddress.toXmlNode_1(document))
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        billingAddressesNode.appendChild_1(ModDomHelper.createNameValueNodes_3(document, StreetAddressData.NUMBEROFADDRESSES, J.d_toString_0(self.streetAddressList.size_0())))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return billingAddressesNode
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

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68591 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68591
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

