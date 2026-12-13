# Generated Code Do Not Modify
# package tags.generic.order
class_name OrderTag
extends StoreValidationTransformTag

const jinterfaces_OrderTag = " "
const jclassname_OrderTag = "tags.generic.order.OrderTag"

func jfields_OrderTag():
    return self

func jinit_OrderTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_OrderTag()
    pass
    return self

func doStartTag_0():
    while true:
        setName_1("Basic Order View")
        if JThrowable.any_pending and JThrowable.pending != null: break
        setObjectFile_1("views.generic.order.ValidationView")
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                pass
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN65907 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN65907
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(OrderTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

