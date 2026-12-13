# Generated Code Do Not Modify
# package tags
class_name ModifyTag
extends HelperTag

const jinterfaces_ModifyTag = " "
const jclassname_ModifyTag = "tags.ModifyTag"
var logUtil = null

func jfields_ModifyTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ModifyTag_1(tagHelperFactoryInterface):
    super.jinit_HelperTag_1(tagHelperFactoryInterface)
    self.jfields_ModifyTag()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
        self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func insert_0():
    while true:
        var helperClass = J.d_getClass_0(getHelper_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("insert", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(getHelper_0(), null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to insert"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "insert()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func delete_0():
    while true:
        var helperClass = J.d_getClass_0(getHelper_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2(self.commonStrings.delete, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(getHelper_0(), null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to delete"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "delete()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func update_0():
    while true:
        var helperClass = J.d_getClass_0(getHelper_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("update", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(getHelper_0(), null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to update"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "update()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
            var request = self.pageContext.getRequest_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Command: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(getCommand_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" Request URI: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(request.getRequestURI_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.tagStrings.DO_START_TAG)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
            pass
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (getCommand_0() != null):
            setHelper_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.d_compareTo_1(getCommand_0(), commonStrings.INSERT) == 0):
                var output = insert_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                    self.pageContext.getOut_0().print_1((J.jstrs(output) + J.jstrs("<br />")))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), commonStrings.DELETE) == 0):
                var output = delete_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                    self.pageContext.getOut_0().print_1((J.jstrs(output) + J.jstrs("<br />")))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), commonStrings.UPDATE) == 0):
                var output = update_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                    self.pageContext.getOut_0().print_1((J.jstrs(output) + J.jstrs("<br />")))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return self.EVAL_BODY_INCLUDE
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(ModifyTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(ModifyTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

