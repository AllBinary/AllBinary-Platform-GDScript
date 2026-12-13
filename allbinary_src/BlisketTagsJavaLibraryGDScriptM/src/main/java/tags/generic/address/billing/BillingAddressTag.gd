# Generated Code Do Not Modify
# package tags.generic.address.billing
class_name BillingAddressTag
extends StoreValidationTransformTag

const jinterfaces_BillingAddressTag = " "
const jclassname_BillingAddressTag = "tags.generic.address.billing.BillingAddressTag"

func jfields_BillingAddressTag():
    return self

func jinit_BillingAddressTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_BillingAddressTag()
    pass
    return self

func doStartTag_0():
    while true:
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                setName_1("Basic Billing Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.billing.ValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.EDIT) == 0):
                setName_1("Basic Billing Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.billing.EditValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.NEW) == 0):
                setName_1("Basic Billing Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.billing.NewValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.INSERT) == 0):
                setName_1("Basic Billing Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.billing.AddValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.DELETE) == 0):
                setName_1("Basic Billing Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.billing.DeleteValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), BillingAddressData.SELECT) == 0):
                setName_1("Basic Billing Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.billing.SelectValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), BillingAddressData.SETTOSHIPPINGADDRESS) == 0):
                setName_1("Basic Billing Address View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.generic.address.billing.SetValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN66609 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN66609
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(BillingAddressTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(BillingAddressTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

