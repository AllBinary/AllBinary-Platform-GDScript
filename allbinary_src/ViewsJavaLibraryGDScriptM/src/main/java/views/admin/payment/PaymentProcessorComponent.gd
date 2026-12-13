# Generated Code Do Not Modify
# package views.admin.payment
class_name PaymentProcessorComponent
extends HttpStoreComponentView

const jinterfaces_PaymentProcessorComponent = " "
const jclassname_PaymentProcessorComponent = "views.admin.payment.PaymentProcessorComponent"
var logUtil = null

func jfields_PaymentProcessorComponent():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PaymentProcessorComponent_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_PaymentProcessorComponent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addDomNodeInterfaces_0():
    var paymentProcessorInterface = PaymentProcessorInterfaceFactory.getInstance_0().getInstance_1(getTransformInfoInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    paymentProcessorInterface.process_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var httpTransformInfoInterface = getTransformInfoInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    httpTransformInfoInterface.getWeblisketSession_0().removeBasket_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    addDomNodeInterface_1(paymentProcessorInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67719 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67719
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

