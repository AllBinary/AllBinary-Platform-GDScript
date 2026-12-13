# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.gateway.processor
class_name PaymentProcessorInterfaceFactory
extends JObject

const jinterfaces_PaymentProcessorInterfaceFactory = " "
const jclassname_PaymentProcessorInterfaceFactory = "org.allbinary.business.user.commerce.money.payment.gateway.processor.PaymentProcessorInterfaceFactory"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_PaymentProcessorInterfaceFactory()
    return instance
static func jset_instance(value):
    jclinit_PaymentProcessorInterfaceFactory()
    instance = value
    return value

static var jclinitstate_PaymentProcessorInterfaceFactory = false
static func jclinit_PaymentProcessorInterfaceFactory():
    if jclinitstate_PaymentProcessorInterfaceFactory:
        return
    jclinitstate_PaymentProcessorInterfaceFactory = true
    instance = PaymentProcessorInterfaceFactory.new().jinit_PaymentProcessorInterfaceFactory_0()

func jfields_PaymentProcessorInterfaceFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_PaymentProcessorInterfaceFactory()
    return PaymentProcessorInterfaceFactory.instance

func jinit_PaymentProcessorInterfaceFactory_0():
    jclinit_PaymentProcessorInterfaceFactory()
    super.jinit_JObject_0()
    self.jfields_PaymentProcessorInterfaceFactory()
    pass
    return self

func getInstance_1(transformInfoInterface):
    while true:
        var paymentTransactionInterface = PaymentTransactionInterfaceRequestFactory.getInstance_0().getInstance_1(transformInfoInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var gatewayName = paymentTransactionInterface.getOrderHistory_0().getPaymentMethod_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not StringValidationUtil.getInstance_0().isEmpty_1(gatewayName)):
            var paymentType = PaymentTypeUtil.getInstance_0().get_1(gatewayName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var paymentProcessorInterfaceFactoryInterface = paymentType.getPaymentProcessorInterfaceFactoryInterface_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN68328 = paymentProcessorInterfaceFactoryInterface.getInstance_2(transformInfoInterface, paymentTransactionInterface)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN68328
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Error Getting PaymentProcessorInterface"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PAYMENTERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

