# Generated Code Do Not Modify
# package views.generic.address.billing
class_name ValidationView
extends BillingAddressesView

const jinterfaces_ValidationView = " ValidationComponentInterface "
const jclassname_ValidationView = "views.generic.address.billing.ValidationView"

func jfields_ValidationView():
    return self

func jinit_ValidationView_1(transformInfoInterface):
    super.jinit_BillingAddressesView_1(transformInfoInterface)
    self.jfields_ValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    var billingAddressesEntity = BillingAddressesEntity.new().jinit_BillingAddressesEntity_1(getWeblisketSession_0().getUserName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.streetAddresses = billingAddressesEntity.get_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.streetAddresses == null):
        return false
    if (self.streetAddresses.size_0() < 1):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return true

func validationInfo_0():
    return "No Billing Addresses to display.<br />"

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

