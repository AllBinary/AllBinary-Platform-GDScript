# Generated Code Do Not Modify
# package views.generic.shipping
class_name ShippingMethodsView
extends HttpStoreComponentView

const jinterfaces_ShippingMethodsView = " DomNodeInterface "
const jclassname_ShippingMethodsView = "views.generic.shipping.ShippingMethodsView"
var logUtil = null
var shippingMethods = null
var storeFrontInterface = null

func jfields_ShippingMethodsView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ShippingMethodsView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_ShippingMethodsView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.storeFrontInterface = StoreFrontFactory.getInstance_1(getTransformInfoInterface_0().getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.shippingMethods = ShippingMethods.new().jinit_ShippingMethods_2(self.abeClientInformation, self.storeFrontInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    while true:
        var shippingMethodsNode = document.createElement_1(ShippingMethodsData.SHIPPINGMETHODSORDERSUMMARIES)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var order = getWeblisketSession_0().getOrder_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var basket = getWeblisketSession_0().getOrder_0().getBasket_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var shippingAddressesEntityInterface = ShippingAddressesEntityFactory.getInstance_0().getInstance_1(getWeblisketSession_0().getUserName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var streetAddress = shippingAddressesEntityInterface.getDefault_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var shippingVector = self.shippingMethods.get_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = shippingVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var shippingMethodNode = document.createElement_1(ShippingMethodsData.SHIPPINGMETHODORDERSUMMARY)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var shipping = shippingVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var shippingView = shipping
                shippingMethodNode.appendChild_1(shippingView.toXmlNode_1(document))
                if JThrowable.any_pending and JThrowable.pending != null: break
                var shippingCost = shipping.getCost_1(order)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var subTotal = basket.getSubTotal_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var taxRate = TaxFactory.getInstance_0().getInstance_2(self.abeClientInformation, self.storeFrontInterface).getTaxRate_2(streetAddress, self.storeFrontInterface)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var tax = Money.new().jinit_Money_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                var total = Money.new().jinit_Money_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                total.add_1(J.d_toString_0(shippingCost))
                if JThrowable.any_pending and JThrowable.pending != null: break
                total.add_1(J.d_toString_0(subTotal))
                if JThrowable.any_pending and JThrowable.pending != null: break
                tax.add_1(J.d_toString_0(total))
                if JThrowable.any_pending and JThrowable.pending != null: break
                tax.multiply_1(taxRate)
                if JThrowable.any_pending and JThrowable.pending != null: break
                total.add_1(J.d_toString_0(tax))
                if JThrowable.any_pending and JThrowable.pending != null: break
                shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(document, ShippingMethodsData.SHIPPINGCOST, J.d_toString_0(shippingCost)))
                if JThrowable.any_pending and JThrowable.pending != null: break
                shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(document, ShippingMethodsData.TAXRATE, J.d_toString_0(taxRate)))
                if JThrowable.any_pending and JThrowable.pending != null: break
                shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(document, ShippingMethodsData.SUBTOTAL, J.d_toString_0(subTotal)))
                if JThrowable.any_pending and JThrowable.pending != null: break
                shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(document, ShippingMethodsData.TAX, J.d_toString_0(tax)))
                if JThrowable.any_pending and JThrowable.pending != null: break
                shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(document, ShippingMethodsData.TOTAL, J.d_toString_0(total)))
                if JThrowable.any_pending and JThrowable.pending != null: break
                shippingMethodNode.appendChild_1(ModDomHelper.createNameValueNodes_3(document, EntryData.getInstance_0().DEFAULT, self.shippingMethods.getDefault_0().getName_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
                shippingMethodsNode.appendChild_1(shippingMethodNode)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return shippingMethodsNode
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
        var jreturnN70185 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70185
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to view ShippingMethods"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

