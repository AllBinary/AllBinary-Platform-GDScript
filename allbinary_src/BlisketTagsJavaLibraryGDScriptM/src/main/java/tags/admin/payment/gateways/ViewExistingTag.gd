# Generated Code Do Not Modify
# package tags.admin.payment.gateways
class_name ViewExistingTag
extends StoreValidationTransformTag

const jinterfaces_ViewExistingTag = " "
const jclassname_ViewExistingTag = "tags.admin.payment.gateways.ViewExistingTag"

func jfields_ViewExistingTag():
    return self

func jinit_ViewExistingTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_ViewExistingTag()
    pass
    return self

func doStartTag_0():
    while true:
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                setName_1("Validation User View")
                if JThrowable.any_pending and JThrowable.pending != null: break
                setObjectFile_1("views.admin.payment.gateways.SelectExistingValidationView")
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN65912 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN65912
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(ViewExistingTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

