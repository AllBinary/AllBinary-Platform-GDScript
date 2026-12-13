# Generated Code Do Not Modify
# package views.admin.payment.gateway
class_name PaymentGatewayComponent
extends HttpStoreComponentView

const jinterfaces_PaymentGatewayComponent = " "
const jclassname_PaymentGatewayComponent = "views.admin.payment.gateway.PaymentGatewayComponent"
var logUtil = null
var paymentGatewayInterface = null

func jfields_PaymentGatewayComponent():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PaymentGatewayComponent_2(transformInfoInterface, paymentGatewayInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_PaymentGatewayComponent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.paymentGatewayInterface = paymentGatewayInterface
    return self

func addDomNodeInterfaces_0():
    var paymentType = BasicPaymentTypeUtil.getInstance_0().get_1(self.paymentGatewayInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var paymentGatewayDomNodeFactoryInterface = paymentType.getPaymentGatewayDomNodeFactoryInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var domNodeInterface = paymentGatewayDomNodeFactoryInterface.getInstance_1(self.paymentGatewayInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addDomNodeInterface_1(domNodeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67865 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67865
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to view payment gateway"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

