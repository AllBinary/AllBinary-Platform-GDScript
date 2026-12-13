# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway
class_name PaymentGatewayInterfaceFactory
extends JObject

const jinterfaces_PaymentGatewayInterfaceFactory = " PaymentGatewayInterfaceFactoryInterface "
const jclassname_PaymentGatewayInterfaceFactory = "org.allbinary.business.user.commerce.money.payment.gateway.PaymentGatewayInterfaceFactory"
var logUtil = null

func jfields_PaymentGatewayInterfaceFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PaymentGatewayInterfaceFactory_0():
    super.jinit_JObject_0()
    self.jfields_PaymentGatewayInterfaceFactory()
    pass
    return self

func getInstance_1_HttpServletRequest(httpServletRequest):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENT):
            self.logUtil.putF_3("Getting", self, commonStrings.GET_INSTANCE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67948 = getInstance_1_HttpServletRequest(RequestParams.new().jinit_RequestParams_1(httpServletRequest).toHashMap_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67948
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENTERROR):
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "getInstance(HttpServletRequest)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_1_BasicPaymentType(paymentType):
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(J.d_toString_0(PaymentGatewayData.NAME), paymentType.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return getInstance_1_HashMap(hashMap)

func getInstance_1_HashMap(hashMap):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var gatewayName = hashMap.get_1(J.d_toString_0(PaymentGatewayData.NAME))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var paymentType = BasicPaymentTypeUtil.getInstance_0().get_1(gatewayName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENT):
            self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Getting PaymentGatewayInterface for PaymentType: ") + J.jstrs(paymentType.getName_0()))) + J.jstrs(" with: "))) + J.jstr(hashMap)), self, commonStrings.GET_INSTANCE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var paymentGatewayInterfaceFactoryInterface = paymentType.getPaymentGatewayInterfaceFactoryInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68823 = paymentGatewayInterfaceFactoryInterface.getInstance_1(hashMap)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68823
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENTERROR):
            self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

