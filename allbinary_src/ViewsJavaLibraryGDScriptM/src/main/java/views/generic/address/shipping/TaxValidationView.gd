# Generated Code Do Not Modify
# package views.generic.address.shipping
class_name TaxValidationView
extends ShippingAddressView

const jinterfaces_TaxValidationView = " ValidationComponentInterface "
const jclassname_TaxValidationView = "views.generic.address.shipping.TaxValidationView"

func jfields_TaxValidationView():
    return self

func jinit_TaxValidationView_1(transformInfoInterface):
    super.jinit_ShippingAddressView_1(transformInfoInterface)
    self.jfields_TaxValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    var billingAddressesEntity = ShippingAddressesEntity.new().jinit_ShippingAddressesEntity_1(getWeblisketSession_0().getUserName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var streetAddressList = billingAddressesEntity.get_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (streetAddressList == null):
        return false
    var size = streetAddressList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var aStreetAddress = streetAddressList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (J.s_compareTo_1(aStreetAddress.getName_0(), ShippingAddressData.TAX) == 0):
                self.streetAddress = aStreetAddress
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return false

func validationInfo_0():
    return StringUtil.getInstance_0().EMPTY_STRING

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

