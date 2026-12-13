# Generated Code Do Not Modify
# package tags.generic.basket
class_name MiniBasketTag
extends StoreValidationTransformTag

const jinterfaces_MiniBasketTag = " "
const jclassname_MiniBasketTag = "tags.generic.basket.MiniBasketTag"

func jfields_MiniBasketTag():
    return self

func jinit_MiniBasketTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_MiniBasketTag()
    pass
    return self

func doStartTag_0():
    while true:
        setName_1("Mini Basket View")
        if JThrowable.any_pending and JThrowable.pending != null: break
        setObjectFile_1("views.generic.basket.mini.ValidationView")
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                pass
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN65943 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN65943
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(MiniBasketTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(MiniBasketTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

