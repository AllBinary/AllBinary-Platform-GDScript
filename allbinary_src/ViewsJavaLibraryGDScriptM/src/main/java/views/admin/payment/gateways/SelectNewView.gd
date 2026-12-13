# Generated Code Do Not Modify
# package views.admin.payment.gateways
class_name SelectNewView
extends PaymentGatewayViewAbstract

const jinterfaces_SelectNewView = " "
const jclassname_SelectNewView = "views.admin.payment.gateways.SelectNewView"
var logUtil = null

func jfields_SelectNewView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_SelectNewView_1(transformInfoInterface):
    super.jinit_PaymentGatewayViewAbstract_1(transformInfoInterface)
    self.jfields_SelectNewView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func view_0():
    while true:
        var paymentGatewayEntityInterface = PaymentGatewayEntityFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var existingGateways = paymentGatewayEntityInterface.findPaymentTypeVectorByStore_1(getPaymentGatewayPrimaryKey_0().getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var allGatewaysLessExisting = BasicPaymentTypeUtil.getInstance_0().difference_1(existingGateways)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67680 = PaymentGatewaysView.new().jinit_PaymentGatewaysView_2(getTransformInfoInterface_0(), allGatewaysLessExisting).view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67680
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

