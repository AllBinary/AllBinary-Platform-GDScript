# Generated Code Do Not Modify
# package views.admin.payment.gateway
class_name GatewayValidationView
extends HttpStoreComponentView

const jinterfaces_GatewayValidationView = " ValidationComponentInterface "
const jclassname_GatewayValidationView = "views.admin.payment.gateway.GatewayValidationView"

func jfields_GatewayValidationView():
    return self

func jinit_GatewayValidationView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_GatewayValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    return true

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func validationInfo_0():
    JThrowable.jraise(Exception.new().jinit_Exception_1("validationInfo"))
    return J.jnil()

func toXmlDoc_0():
    return J.jnil()

func toXmlNode_1(document):
    return J.jnil()

func view_0():
    return GatewayView.new().jinit_GatewayView_1(getTransformInfoInterface_0()).view_0()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

