# Generated Code Do Not Modify
# package tags.generic.basket
class_name BasketTag
extends StoreValidationTransformTag

const jinterfaces_BasketTag = " "
const jclassname_BasketTag = "tags.generic.basket.BasketTag"

func jfields_BasketTag():
    return self

func jinit_BasketTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_BasketTag()
    pass
    return self

func doStartTag_0():
    while true:
        setName_1("Basic Basket View")
        if JThrowable.any_pending and JThrowable.pending != null: break
        setObjectFile_1("views.generic.basket.ValidationView")
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                pass
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN65903 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN65903
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(BasketTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

