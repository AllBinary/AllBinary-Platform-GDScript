# Generated Code Do Not Modify
# package views.generic.payment
class_name PaymentView
extends HttpStoreComponentView

const jinterfaces_PaymentView = " DomNodeInterface "
const jclassname_PaymentView = "views.generic.payment.PaymentView"
var logUtil = null

func jfields_PaymentView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PaymentView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_PaymentView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    while true:
        var paymentNode = document.createElement_1(PaymentData.PAYMENT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        document.appendChild_1(paymentNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var paymentVector = PaymentEntityFactory.getInstance_0().getPaymentEntityInstance_0().get_1(getWeblisketSession_0().getUserName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = paymentVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var payment = paymentVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                paymentNode.appendChild_1(payment.toXmlNode_1(document))
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return paymentNode
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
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
        var jreturnN68311 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68311
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to view Payment"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

