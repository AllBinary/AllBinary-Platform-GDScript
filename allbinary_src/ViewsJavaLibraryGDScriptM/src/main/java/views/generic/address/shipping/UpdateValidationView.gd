# Generated Code Do Not Modify
# package views.generic.address.shipping
class_name UpdateValidationView
extends ShippingAddressView

const jinterfaces_UpdateValidationView = " ValidationComponentInterface "
const jclassname_UpdateValidationView = "views.generic.address.shipping.UpdateValidationView"

func jfields_UpdateValidationView():
    return self

func jinit_UpdateValidationView_1(transformInfoInterface):
    super.jinit_ShippingAddressView_1(transformInfoInterface)
    self.jfields_UpdateValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    self.streetAddress = StreetAddress.new().jinit_StreetAddress_1(getRequest_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(self.streetAddress.isValid_0(), false):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.streetAddress.isValid_0()

func validationInfo_0():
    return self.streetAddress.validationInfo_0()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

