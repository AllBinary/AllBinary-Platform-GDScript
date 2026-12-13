# Generated Code Do Not Modify
# package admin.tags
class_name QuoteRequestTag
extends TableTag

const jinterfaces_QuoteRequestTag = " "
const jclassname_QuoteRequestTag = "admin.tags.QuoteRequestTag"
var logUtil = null
var storeName = null

func jfields_QuoteRequestTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_QuoteRequestTag_0():
    super.jinit_TableTag_0()
    self.jfields_QuoteRequestTag()
    setTagHelperFactory_1(QuoteHelperFactory.new().jinit_QuoteHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(QuoteRequestHelperFactory.new().jinit_QuoteRequestHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setStoreName_1(storeName):
    self.storeName = storeName

func email_0():
    while true:
        var anyType = QuoteHelperFactory.new().jinit_QuoteHelperFactory_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var helperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("email", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to send QuoteRequest emails"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "sendEmail()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        if (getCommand_0() != null):
            getPropertiesHashMap_0().put_2(StoreFrontData.getInstance_0().NAME, self.storeName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.d_compareTo_1(getCommand_0(), "EMAIL") == 0):
                email_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                return self.EVAL_BODY_INCLUDE
            else:
                var jreturnN68189 = super.doStartTag_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN68189
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(QuoteRequestTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(QuoteRequestTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(QuoteRequestTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

