# Generated Code Do Not Modify
# package views.generic.address.shipping
class_name ValidationView
extends ShippingAddressesView

const jinterfaces_ValidationView = " ValidationComponentInterface "
const jclassname_ValidationView = "views.generic.address.shipping.ValidationView"

func jfields_ValidationView():
    return self

func jinit_ValidationView_1(transformInfoInterface):
    super.jinit_ShippingAddressesView_1(transformInfoInterface)
    self.jfields_ValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    var billingAddressesEntity = ShippingAddressesEntity.new().jinit_ShippingAddressesEntity_1(getWeblisketSession_0().getUserName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.streetAddressList = billingAddressesEntity.get_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.streetAddressList == null):
        return false
    var size = self.streetAddressList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var streetAddress = self.streetAddressList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if J.jsame(streetAddress.isValid_0(), false):
                self.streetAddressList.remove_1(streetAddress)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (self.streetAddressList.size_0() < 1):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return true

func validationInfo_0():
    return "No Shipping Addresses to display.<br />"

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

