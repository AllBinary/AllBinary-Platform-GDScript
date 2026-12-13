# Generated Code Do Not Modify
# package tags.generic.address.shipping
class_name TaxAddressTag
extends StoreValidationTransformTag

const jinterfaces_TaxAddressTag = " "
const jclassname_TaxAddressTag = "tags.generic.address.shipping.TaxAddressTag"

func jfields_TaxAddressTag():
    return self

func jinit_TaxAddressTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_TaxAddressTag()
    pass
    return self

func doStartTag_0():
    while true:
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                setName_1("Basic Shipping Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.shipping.TaxValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.NEW) == 0):
                setName_1("Basic Shipping Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.shipping.NewValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.INSERT) == 0):
                setName_1("Basic Shipping Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.shipping.AddTaxValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.UPDATE) == 0):
                setName_1("Basic Shipping Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.shipping.UpdateTaxValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN66268 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN66268
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(TaxAddressTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(TaxAddressTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

