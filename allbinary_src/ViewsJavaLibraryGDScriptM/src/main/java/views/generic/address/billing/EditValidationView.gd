# Generated Code Do Not Modify
# package views.generic.address.billing
class_name EditValidationView
extends BillingAddressView

const jinterfaces_EditValidationView = " ValidationComponentInterface "
const jclassname_EditValidationView = "views.generic.address.billing.EditValidationView"
var value = null

func jfields_EditValidationView():
    return self

func jinit_EditValidationView_1(transformInfoInterface):
    super.jinit_BillingAddressView_1(transformInfoInterface)
    self.jfields_EditValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.value = getPageContext_0().getRequest_0().getParameter_1(StreetAddressData.ID)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    if (getWeblisketSession_0().getUserName_0() != null):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var billingAddressesEntity = BillingAddressesEntity.new().jinit_BillingAddressesEntity_1(getWeblisketSession_0().getUserName_0())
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

