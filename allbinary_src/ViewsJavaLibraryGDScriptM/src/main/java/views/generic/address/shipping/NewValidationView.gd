# Generated Code Do Not Modify
# package views.generic.address.shipping
class_name NewValidationView
extends ShippingAddressView

const jinterfaces_NewValidationView = " ValidationComponentInterface "
const jclassname_NewValidationView = "views.generic.address.shipping.NewValidationView"

func jfields_NewValidationView():
    return self

func jinit_NewValidationView_1(transformInfoInterface):
    super.jinit_ShippingAddressView_1(transformInfoInterface)
    self.jfields_NewValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    self.streetAddress = StreetAddress.new().jinit_StreetAddress_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return true

func validationInfo_0():
    return "Please contact the administrator."

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

