# Generated Code Do Not Modify
# package views.generic.address.shipping
class_name SelectValidationView
extends ShippingAddressView

const jinterfaces_SelectValidationView = " ValidationComponentInterface "
const jclassname_SelectValidationView = "views.generic.address.shipping.SelectValidationView"

func jfields_SelectValidationView():
    return self

func jinit_SelectValidationView_1(transformInfoInterface):
    super.jinit_ShippingAddressView_1(transformInfoInterface)
    self.jfields_SelectValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    return true

func validationInfo_0():
    return MESSAGES.CONTACTADMIN

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

