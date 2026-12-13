# Generated Code Do Not Modify
# package tags.generic.payment
class_name PaymentTag
extends StoreValidationTransformTag

const jinterfaces_PaymentTag = " "
const jclassname_PaymentTag = "tags.generic.payment.PaymentTag"

func jfields_PaymentTag():
    return self

func jinit_PaymentTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_PaymentTag()
    pass
    return self

func doStartTag_0():
    while true:
        setName_1("Basic Payment View")
        if JThrowable.any_pending and JThrowable.pending != null: break
        setObjectFile_1("views.generic.payment.ValidationView")
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (getCommand_0() != null):
            if (((J.d_compareTo_1(getCommand_0(), PaymentData.VIEW) == 0) or (J.d_compareTo_1(getCommand_0(), PaymentData.CHANGE) == 0)) or (J.d_compareTo_1(getCommand_0(), PaymentData.ADDNEW) == 0)):
                pass
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.INSERT) == 0):
                pass
            elif (J.d_compareTo_1(getCommand_0(), self.commonStrings.DELETE) == 0):
                return self.EVAL_BODY_INCLUDE
            elif (J.d_compareTo_1(getCommand_0(), PaymentData.SELECT) == 0):
                return self.EVAL_BODY_INCLUDE
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN66273 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN66273
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(PaymentTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(PaymentTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

