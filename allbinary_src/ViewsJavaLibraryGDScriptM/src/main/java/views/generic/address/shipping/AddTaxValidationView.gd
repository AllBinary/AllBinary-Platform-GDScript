# Generated Code Do Not Modify
# package views.generic.address.shipping
class_name AddTaxValidationView
extends ShippingAddressView

const jinterfaces_AddTaxValidationView = " ValidationComponentInterface "
const jclassname_AddTaxValidationView = "views.generic.address.shipping.AddTaxValidationView"
var logUtil = null

func jfields_AddTaxValidationView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AddTaxValidationView_1(transformInfoInterface):
    super.jinit_ShippingAddressView_1(transformInfoInterface)
    self.jfields_AddTaxValidationView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_0():
    while true:
        self.streetAddress = StreetAddress.new().jinit_StreetAddress_1(getRequest_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeFrontInterface = StoreFrontFactory.getInstance_1(getTransformInfoInterface_0().getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var taxInterface = TaxFactory.getInstance_0().getInstance_2(self.abeClientInformation, storeFrontInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (taxInterface == null):
            return false
        if J.jsame(taxInterface.isValid_2(self.streetAddress, storeFrontInterface), false):
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        var billingAddressesEntity = ShippingAddressesEntity.new().jinit_ShippingAddressesEntity_1(getWeblisketSession_0().getUserName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var streetAddressList = billingAddressesEntity.get_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (streetAddressList == null):
            return false
        var size = streetAddressList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var aStreetAddress = streetAddressList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (J.s_compareTo_1(aStreetAddress.getName_0(), ShippingAddressData.TAX) == 0):
                    return false
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to validate", self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func validationInfo_0():
    while true:
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var storeFrontInterface = StoreFrontFactory.getInstance_1(getTransformInfoInterface_0().getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var taxInterface = TaxFactory.getInstance_0().getInstance_2(self.abeClientInformation, storeFrontInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (taxInterface == null):
            stringBuffer.append_1("Unable to Load Tax Component<br/>")
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            if J.jsame(taxInterface.isValid_2(self.streetAddress, storeFrontInterface), false):
                stringBuffer.append_1("Unable to validate address with Tax Component<br/>")
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var billingAddressesEntity = ShippingAddressesEntity.new().jinit_ShippingAddressesEntity_1(getWeblisketSession_0().getUserName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var streetAddressList = billingAddressesEntity.get_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = streetAddressList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var aStreetAddress = streetAddressList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (J.s_compareTo_1(aStreetAddress.getName_0(), ShippingAddressData.TAX) == 0):
                    stringBuffer.append_1("Not a valid tax location<br/>")
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69445 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69445
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4("Failed to create validateInfo", self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error Creating ValidationInfo"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toValidationInfoDoc_0():
    return J.jnil()

func toValidationInfoNode_1(document):
    return J.jnil()

func getTransformInfoInterface_0():
    return super.getTransformInfoInterface_0()

