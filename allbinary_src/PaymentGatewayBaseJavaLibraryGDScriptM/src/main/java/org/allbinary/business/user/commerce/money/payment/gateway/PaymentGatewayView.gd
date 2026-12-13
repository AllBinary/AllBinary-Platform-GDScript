# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
class_name PaymentGatewayView
extends JObject

const jinterfaces_PaymentGatewayView = " DomNodeInterface "
const jclassname_PaymentGatewayView = "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayView"
var logUtil = null
var commonStrings = null
var paymentGatewayInterface = null

func jfields_PaymentGatewayView():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_PaymentGatewayView_1(paymentGatewayInterface):
    super.jinit_JObject_0()
    self.jfields_PaymentGatewayView()
    self.paymentGatewayInterface = paymentGatewayInterface
    return self

func getPaymentGatewayInterface_0():
    return self.paymentGatewayInterface

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3(self.commonStrings.START, self, "toXmlNode")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var hashMap = PaymentGatewayMapping.new().jinit_PaymentGatewayMapping_1(self.paymentGatewayInterface).toHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        hashMap.putAll_1(toHashMap_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var paymentGatewayNode = ModDomHelper.createNodeWithValueNodes_3(document, J.d_toString_0(PaymentGatewayData.NAME), hashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return paymentGatewayNode
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "toXmlNode", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

