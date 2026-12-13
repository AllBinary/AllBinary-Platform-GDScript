# Generated Code Do Not Modify
# package views.admin.payment.gateways
class_name SelectNewValidationView
extends HttpStoreComponentView

const jinterfaces_SelectNewValidationView = " ValidationComponentInterface "
const jclassname_SelectNewValidationView = "views.admin.payment.gateways.SelectNewValidationView"

func jfields_SelectNewValidationView():
    return self

func jinit_SelectNewValidationView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_SelectNewValidationView()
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
    return SelectNewView.new().jinit_SelectNewView_1(getTransformInfoInterface_0()).view_0()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

