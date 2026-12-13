# Generated Code Do Not Modify
# package views.admin.payment.gateways
class_name PaymentGatewaysView
extends HttpStoreComponentView

const jinterfaces_PaymentGatewaysView = " DomNodeInterface "
const jclassname_PaymentGatewaysView = "views.admin.payment.gateways.PaymentGatewaysView"
var logUtil = null
var paymentGatewayVector = null

func jfields_PaymentGatewaysView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PaymentGatewaysView_2(transformInfoInterface, gatewayVector):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_PaymentGatewaysView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.paymentGatewayVector = gatewayVector
    return self

func toXmlNode_1(document):
    while true:
        var storeName = getTransformInfoInterface_0().getStoreName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var paymentGatewaysNode = document.createElement_1(PaymentGatewaysData.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = self.paymentGatewayVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var paymentType = self.paymentGatewayVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var hashMap = paymentType.toHashMap_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                hashMap.put_2(EntryData.getInstance_0().DEFAULT, PaymentTypeUtil.getInstance_0().getDefault_1(storeName).getBasicPaymentType_0().getName_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                var paymentGatewayNode = ModDomHelper.createNodeWithValueNodes_3(document, J.d_toString_0(PaymentGatewayData.NAME), hashMap)
                if JThrowable.any_pending and JThrowable.pending != null: break
                paymentGatewaysNode.appendChild_1(paymentGatewayNode)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return paymentGatewaysNode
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
        var jreturnN68688 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68688
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to view payment gateways"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

