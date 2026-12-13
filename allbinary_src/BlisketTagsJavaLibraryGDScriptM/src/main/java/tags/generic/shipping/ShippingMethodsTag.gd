# Generated Code Do Not Modify
# package tags.generic.shipping
class_name ShippingMethodsTag
extends StoreValidationTransformTag

const jinterfaces_ShippingMethodsTag = " "
const jclassname_ShippingMethodsTag = "tags.generic.shipping.ShippingMethodsTag"

func jfields_ShippingMethodsTag():
    return self

func jinit_ShippingMethodsTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_ShippingMethodsTag()
    pass
    return self

func doStartTag_0():
    while true:
        if (getCommand_0() != null):
            setName_1("Basic Shipping View")
            if JThrowable.any_pending and JThrowable.pending != null: break
            setObjectFile_1("views.generic.shipping.ValidationView")
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                pass
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN65951 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN65951
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(ShippingMethodsTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(ShippingMethodsTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

