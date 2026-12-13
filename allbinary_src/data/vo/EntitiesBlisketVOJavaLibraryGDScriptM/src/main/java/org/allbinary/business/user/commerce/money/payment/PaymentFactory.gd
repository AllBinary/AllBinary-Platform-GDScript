# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment
class_name PaymentFactory
extends JObject

const jinterfaces_PaymentFactory = " "
const jclassname_PaymentFactory = "org.allbinary.business.user.commerce.money.payment.PaymentFactory"

func jfields_PaymentFactory():
    return self

func jinit_PaymentFactory_0():
    super.jinit_JObject_0()
    self.jfields_PaymentFactory()
    pass
    return self

static func getInstance_1(request):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var jreturnN67493 = Payment.new().jinit_Payment_1(request)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67493
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().FACTORYERROR):
            logUtil.put_4(commonStrings.EXCEPTION, "PaymentFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

