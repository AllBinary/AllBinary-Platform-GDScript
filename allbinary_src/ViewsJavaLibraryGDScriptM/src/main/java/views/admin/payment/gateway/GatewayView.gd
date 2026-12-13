# Generated Code Do Not Modify
# package views.admin.payment.gateway
class_name GatewayView
extends PaymentGatewayViewAbstract

const jinterfaces_GatewayView = " "
const jclassname_GatewayView = "views.admin.payment.gateway.GatewayView"
var logUtil = null

func jfields_GatewayView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GatewayView_1(transformInfoInterface):
    super.jinit_PaymentGatewayViewAbstract_1(transformInfoInterface)
    self.jfields_GatewayView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_1(request):
    super.getFormData_1(request)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if StringValidationUtil.getInstance_0().isEmpty_1(getPaymentGatewayPrimaryKey_0().getName_0()):
        getPaymentGatewayPrimaryKey_0().setName_1(getWeblisketSession_0().getPaymentMethod_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        var paymentGatewayInterface = PaymentGatewayEntityFactory.getInstance_0().getPaymentGatewayInterface_2(getPaymentGatewayPrimaryKey_0().getStoreName_0(), BasicPaymentTypeUtil.getInstance_0().get_1(getPaymentGatewayPrimaryKey_0().getName_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67943 = PaymentGatewayComponent.new().jinit_PaymentGatewayComponent_2(getTransformInfoInterface_0(), paymentGatewayInterface).view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67943
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "edit()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

