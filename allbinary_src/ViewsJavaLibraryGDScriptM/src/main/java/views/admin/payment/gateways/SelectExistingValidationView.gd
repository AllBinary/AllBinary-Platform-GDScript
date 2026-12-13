# Generated Code Do Not Modify
# package views.admin.payment.gateways
class_name SelectExistingValidationView
extends HttpStoreComponentView

const jinterfaces_SelectExistingValidationView = " ValidationComponentInterface "
const jclassname_SelectExistingValidationView = "views.admin.payment.gateways.SelectExistingValidationView"

func jfields_SelectExistingValidationView():
    return self

func jinit_SelectExistingValidationView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_SelectExistingValidationView()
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
    return SelectExistingView.new().jinit_SelectExistingView_1(getTransformInfoInterface_0()).view_0()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

