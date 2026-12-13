# Generated Code Do Not Modify
# package views.admin.payment.gateways
class_name SelectExistingView
extends PaymentGatewayViewAbstract

const jinterfaces_SelectExistingView = " "
const jclassname_SelectExistingView = "views.admin.payment.gateways.SelectExistingView"
var logUtil = null

func jfields_SelectExistingView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_SelectExistingView_1(transformInfoInterface):
    super.jinit_PaymentGatewayViewAbstract_1(transformInfoInterface)
    self.jfields_SelectExistingView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func view_0():
    while true:
        var paymentGatewayEntityInterface = PaymentGatewayEntityFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var existingGateways = paymentGatewayEntityInterface.findPaymentTypeVectorByStore_1(getPaymentGatewayPrimaryKey_0().getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67557 = PaymentGatewaysView.new().jinit_PaymentGatewaysView_2(getTransformInfoInterface_0(), existingGateways).view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67557
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

