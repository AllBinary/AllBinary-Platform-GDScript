# Generated Code Do Not Modify
# package tags.admin
class_name UserNameOrderHistoryTag
extends StoreValidationTransformTag

const jinterfaces_UserNameOrderHistoryTag = " "
const jclassname_UserNameOrderHistoryTag = "tags.admin.UserNameOrderHistoryTag"
var status = null

func jfields_UserNameOrderHistoryTag():
    return self

func jinit_UserNameOrderHistoryTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_UserNameOrderHistoryTag()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setStatus_1(value):
    self.status = value

func doStartTag_0():
    while true:
        setName_1("Range Order History View")
        if JThrowable.any_pending and JThrowable.pending != null: break
        setObjectFile_1("views.admin.orderhistory.UserNameOrderHistoryView")
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                pass
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN66021 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN66021
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(UserNameOrderHistoryTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

