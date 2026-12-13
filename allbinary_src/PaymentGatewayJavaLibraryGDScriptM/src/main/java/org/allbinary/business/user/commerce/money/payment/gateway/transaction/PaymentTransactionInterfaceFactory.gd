# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction
class_name PaymentTransactionInterfaceFactory
extends JObject

const jinterfaces_PaymentTransactionInterfaceFactory = " "
const jclassname_PaymentTransactionInterfaceFactory = "org.allbinary.business.user.commerce.money.payment.gateway.transaction.PaymentTransactionInterfaceFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_PaymentTransactionInterfaceFactory()
    return instance
static func jset_instance(value):
    jclinit_PaymentTransactionInterfaceFactory()
    instance = value
    return value

static var jclinitstate_PaymentTransactionInterfaceFactory = false
static func jclinit_PaymentTransactionInterfaceFactory():
    if jclinitstate_PaymentTransactionInterfaceFactory:
        return
    jclinitstate_PaymentTransactionInterfaceFactory = true
    instance = PaymentTransactionInterfaceFactory.new().jinit_PaymentTransactionInterfaceFactory_0()

func jfields_PaymentTransactionInterfaceFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_PaymentTransactionInterfaceFactory()
    return PaymentTransactionInterfaceFactory.instance

func jinit_PaymentTransactionInterfaceFactory_0():
    jclinit_PaymentTransactionInterfaceFactory()
    super.jinit_JObject_0()
    self.jfields_PaymentTransactionInterfaceFactory()
    pass
    return self

func getInstance_1(orderReview):
    while true:
        var gatewayName = orderReview.getPaymentMethod_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (gatewayName != null):
            var paymentType = PaymentTypeUtil.getInstance_0().get_1(gatewayName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var paymentTransactionInterfaceFactoryInterface = paymentType.getPaymentTransactionInterfaceFactoryInterface_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var paymentTransactionInterface = paymentTransactionInterfaceFactoryInterface.getInstance_1(orderReview)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return paymentTransactionInterface
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs((J.jstrs("Failed to create PaymentTransactionInterface: ") + J.jstrs("GatewayName is: "))) + J.jstrs(gatewayName))))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENTERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4("Failed to generate test data", self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

