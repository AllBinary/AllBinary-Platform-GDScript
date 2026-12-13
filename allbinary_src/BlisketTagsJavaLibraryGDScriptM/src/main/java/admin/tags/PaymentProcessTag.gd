# Generated Code Do Not Modify
# package admin.tags
class_name PaymentProcessTag
extends StoreValidationTransformTag

const jinterfaces_PaymentProcessTag = " "
const jclassname_PaymentProcessTag = "admin.tags.PaymentProcessTag"
var logUtil = null

func jfields_PaymentProcessTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PaymentProcessTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_PaymentProcessTag()
    pass
    return self

func process_0():
    while true:
        var anyType = PaymentProcessHelperFactory.new().jinit_PaymentProcessHelperFactory_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var helperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2(self.commonStrings.PROCESS, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(anyType, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LICENSINGERROR):
            self.logUtil.put_4("LicensingException", self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        if (((J.d_compareTo_1(getCommand_0(), GLOBALS2.AUTHORIZEORDEREVALBODYONERROR) == 0) or (J.d_compareTo_1(getCommand_0(), GLOBALS2.AUTHORIZEORDERANDEVALBODY) == 0)) or (J.d_compareTo_1(getCommand_0(), GLOBALS2.AUTHORIZEFORMEVALBODYONERROR) == 0)):
            self.pageContext.getOut_0().print_1((J.jstr(process_0()) + J.jstrs("<br />")))
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.d_compareTo_1(getCommand_0(), GLOBALS2.AUTHORIZEORDEREVALBODYONERROR) == 0):
                return self.SKIP_BODY
            else:
                return self.EVAL_BODY_INCLUDE
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1("No Such Payment Processing Command"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(PaymentProcessTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

