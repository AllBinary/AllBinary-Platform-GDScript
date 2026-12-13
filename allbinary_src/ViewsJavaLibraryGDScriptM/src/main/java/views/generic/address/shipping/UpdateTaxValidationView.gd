# Generated Code Do Not Modify
# package views.generic.address.shipping
class_name UpdateTaxValidationView
extends ShippingAddressView

const jinterfaces_UpdateTaxValidationView = " ValidationComponentInterface "
const jclassname_UpdateTaxValidationView = "views.generic.address.shipping.UpdateTaxValidationView"

func jfields_UpdateTaxValidationView():
    return self

func jinit_UpdateTaxValidationView_1(transformInfoInterface):
    super.jinit_ShippingAddressView_1(transformInfoInterface)
    self.jfields_UpdateTaxValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    self.streetAddress = StreetAddress.new().jinit_StreetAddress_1(getRequest_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeFrontInterface = StoreFrontFactory.getInstance_1(getTransformInfoInterface_0().getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(TaxFactory.getInstance_0().getInstance_2(self.abeClientInformation, storeFrontInterface).isValid_2(self.streetAddress, storeFrontInterface), false):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var billingAddressesEntity = ShippingAddressesEntity.new().jinit_ShippingAddressesEntity_1(getWeblisketSession_0().getUserName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var streetAddressList = billingAddressesEntity.get_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (streetAddressList == null):
        return false
    var count = 0
    var size = streetAddressList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var aStreetAddress = streetAddressList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (J.s_compareTo_1(aStreetAddress.getName_0(), ShippingAddressData.TAX) == 0):
                count = J.jint(count + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (count != 1):
        return false
    return true

func validationInfo_0():
    return "Unable to update tax location."

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

