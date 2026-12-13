# Generated Code Do Not Modify
# package tags.generic.address.shipping
class_name ShippingAddressTag
extends StoreValidationTransformTag

const jinterfaces_ShippingAddressTag = " "
const jclassname_ShippingAddressTag = "tags.generic.address.shipping.ShippingAddressTag"
var value = null

func jfields_ShippingAddressTag():
    return self

func jinit_ShippingAddressTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_ShippingAddressTag()
    pass
    return self

func doStartTag_0():
    while true:
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                setName_1("Basic Shipping Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.shipping.ViewShippingAddressesView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.EDIT) == 0):
                setName_1("Basic Shipping Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.shipping.EditShippingAddressesView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.NEW) == 0):
                setName_1("Basic Shipping Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.shipping.NewShippingAddressesView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.INSERT) == 0):
                setName_1("Basic Shipping Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.shipping.AddShippingAddressesView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.DELETE) == 0):
                setName_1("Basic Shipping Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.shipping.DeleteShippingAddressesView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), ShippingAddressData.SELECT) == 0):
                setName_1("Basic Shipping Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.shipping.SelectShippingAddressesView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), ShippingAddressData.SETTOBILLINGADDRESS) == 0):
                setName_1("Basic Shipping Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.shipping.SetShippingAddressesView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN66639 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN66639
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(ShippingAddressTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(ShippingAddressTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

