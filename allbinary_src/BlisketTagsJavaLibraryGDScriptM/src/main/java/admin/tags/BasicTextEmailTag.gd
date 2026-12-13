# Generated Code Do Not Modify
# package admin.tags
class_name BasicTextEmailTag
extends CustomTagSupport

const jinterfaces_BasicTextEmailTag = " "
const jclassname_BasicTextEmailTag = "admin.tags.BasicTextEmailTag"
var logUtil = null
var subject = null
var body = null

func jfields_BasicTextEmailTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasicTextEmailTag_0():
    super.jinit_CustomTagSupport_0()
    self.jfields_BasicTextEmailTag()
    pass
    return self

func setSubject_1(value):
    self.subject = value

func setBody_1(value):
    self.body = value

func send_0():
    while true:
        var propertiesHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        propertiesHashMap.put_2("Subject", self.subject)
        if JThrowable.any_pending and JThrowable.pending != null: break
        propertiesHashMap.put_2("Body", self.body)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var anyType = BasicTextEmailHelperFactory.new().jinit_BasicTextEmailHelperFactory_0().getInstance_2(propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = J.d_getClass_0(anyType).getMethod_2("send", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return "Email Sent"
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to Send Email."
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "send()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        self.pageContext.getOut_0().print_1(send_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(BasicTextEmailTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(BasicTextEmailTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

