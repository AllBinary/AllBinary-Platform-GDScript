# Generated Code Do Not Modify
# package views.generic.address.shipping
class_name SetValidationView
extends ShippingAddressView

const jinterfaces_SetValidationView = " ValidationComponentInterface "
const jclassname_SetValidationView = "views.generic.address.shipping.SetValidationView"

func jfields_SetValidationView():
    return self

func jinit_SetValidationView_1(transformInfoInterface):
    super.jinit_ShippingAddressView_1(transformInfoInterface)
    self.jfields_SetValidationView()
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

