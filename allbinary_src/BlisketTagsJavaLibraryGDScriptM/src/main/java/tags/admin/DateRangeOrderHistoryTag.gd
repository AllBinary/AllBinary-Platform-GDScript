# Generated Code Do Not Modify
# package tags.admin
class_name DateRangeOrderHistoryTag
extends StoreValidationTransformTag

const jinterfaces_DateRangeOrderHistoryTag = " "
const jclassname_DateRangeOrderHistoryTag = "tags.admin.DateRangeOrderHistoryTag"
var logUtil = null
var status = null

func jfields_DateRangeOrderHistoryTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_DateRangeOrderHistoryTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_DateRangeOrderHistoryTag()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setStatus_1(value):
    self.status = value

func doStartTag_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
            self.logUtil.putF_3("Tag Start", self, self.tagStrings.DO_START_TAG)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        setName_1("Range Order History View")
        if JThrowable.any_pending and JThrowable.pending != null: break
        setObjectFile_1("views.admin.orderhistory.DateRangeOrderHistoryView")
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                pass
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN67657 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN67657
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(DateRangeOrderHistoryTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

