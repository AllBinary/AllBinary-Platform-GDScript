# Generated Code Do Not Modify
# package views.admin.payment.gateway
class_name PaymentGatewayViewAbstract
extends TransformInfoHttpComposite

const jinterfaces_PaymentGatewayViewAbstract = " "
const jclassname_PaymentGatewayViewAbstract = "views.admin.payment.gateway.PaymentGatewayViewAbstract"
var paymentGatewayPrimaryKey = null

func jfields_PaymentGatewayViewAbstract():
    return self

func jinit_PaymentGatewayViewAbstract_1(transformInfoInterface):
    super.jinit_TransformInfoHttpComposite_1(transformInfoInterface)
    self.jfields_PaymentGatewayViewAbstract()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_1(getPageContext_0().getRequest_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_1(request):
    var storeName = getWeblisketSession_0().getStoreName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gatewayName = request.getParameter_1(J.d_toString_0(PaymentGatewayData.NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setPaymentGatewayPrimaryKey_1(PaymentGatewayPrimaryKey.new().jinit_PaymentGatewayPrimaryKey_2(storeName, gatewayName))
    if JThrowable.any_pending and JThrowable.pending != null: return

func getPaymentGatewayPrimaryKey_0():
    return self.paymentGatewayPrimaryKey

func setPaymentGatewayPrimaryKey_1(paymentGatewayPrimaryKey):
    self.paymentGatewayPrimaryKey = paymentGatewayPrimaryKey

