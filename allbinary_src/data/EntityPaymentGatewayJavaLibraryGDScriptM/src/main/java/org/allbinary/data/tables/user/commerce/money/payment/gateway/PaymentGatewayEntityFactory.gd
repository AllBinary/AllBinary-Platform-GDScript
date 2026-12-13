# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.money.payment.gateway
class_name PaymentGatewayEntityFactory
extends JObject

const jinterfaces_PaymentGatewayEntityFactory = " "
const jclassname_PaymentGatewayEntityFactory = "org.allbinary.data.tables.user.commerce.money.payment.gateway.PaymentGatewayEntityFactory"

func jfields_PaymentGatewayEntityFactory():
    return self

func jinit_PaymentGatewayEntityFactory_0():
    super.jinit_JObject_0()
    self.jfields_PaymentGatewayEntityFactory()
    pass
    return self

static func getInstance_0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var jreturnN67479 = PaymentGatewayEntity.new().jinit_PaymentGatewayEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67479
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            logUtil.put_4(commonStrings.EXCEPTION, "PaymentGatewayEntityFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

