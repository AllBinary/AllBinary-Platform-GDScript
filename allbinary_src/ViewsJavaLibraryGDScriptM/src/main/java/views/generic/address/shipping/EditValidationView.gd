# Generated Code Do Not Modify
# package views.generic.address.shipping
class_name EditValidationView
extends ShippingAddressView

const jinterfaces_EditValidationView = " ValidationComponentInterface "
const jclassname_EditValidationView = "views.generic.address.shipping.EditValidationView"
var value = null

func jfields_EditValidationView():
    return self

func jinit_EditValidationView_1(transformInfoInterface):
    super.jinit_ShippingAddressView_1(transformInfoInterface)
    self.jfields_EditValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var httpTransformInfoInterface = getTransformInfoInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.value = httpTransformInfoInterface.getPageContext_0().getRequest_0().getParameter_1(StreetAddressData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    if (getWeblisketSession_0().getUserName_0() != null):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var billingAddressesEntity = ShippingAddressesEntity.new().jinit_ShippingAddressesEntity_1(getWeblisketSession_0().getUserName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.streetAddress = billingAddressesEntity.get_1(self.value)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.streetAddress == null):
        return false
    return self.streetAddress.isValid_0()

func validationInfo_0():
    return self.streetAddress.validationInfo_0()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

