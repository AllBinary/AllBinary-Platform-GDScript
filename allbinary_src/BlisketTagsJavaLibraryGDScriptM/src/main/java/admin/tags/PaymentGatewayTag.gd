# Generated Code Do Not Modify
# package admin.tags
class_name PaymentGatewayTag
extends TableTag

const jinterfaces_PaymentGatewayTag = " "
const jclassname_PaymentGatewayTag = "admin.tags.PaymentGatewayTag"
var logUtil = null

func jfields_PaymentGatewayTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PaymentGatewayTag_0():
    super.jinit_TableTag_0()
    self.jfields_PaymentGatewayTag()
    setTagHelperFactory_1(PaymentGatewayHelperFactory.new().jinit_PaymentGatewayHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(PaymentGatewayHelperFactory.new().jinit_PaymentGatewayHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func process_0():
    while true:
        var anyType = PaymentGatewayHelperFactory.new().jinit_PaymentGatewayHelperFactory_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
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
        self.logUtil.put_4("LicensingException", self, self.commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        if isEnabled_0():
            if (((J.d_compareTo_1(getCommand_0(), GLOBALS2.AUTHORIZEORDEREVALBODYONERROR) == 0) or (J.d_compareTo_1(getCommand_0(), GLOBALS2.AUTHORIZEORDERANDEVALBODY) == 0)) or (J.d_compareTo_1(getCommand_0(), GLOBALS2.AUTHORIZEFORMEVALBODYONERROR) == 0)):
                var output = process_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                if true:
                    self.pageContext.getOut_0().print_1((J.jstrs(output) + J.jstrs("<br />")))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (J.d_compareTo_1(getCommand_0(), GLOBALS2.AUTHORIZEORDEREVALBODYONERROR) == 0):
                    return self.SKIP_BODY
                else:
                    return self.EVAL_BODY_INCLUDE
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                var jreturnN68165 = super.doStartTag_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN68165
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(PaymentGatewayTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(PaymentGatewayTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

