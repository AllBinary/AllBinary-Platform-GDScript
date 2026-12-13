# Generated Code Do Not Modify
# package admin.tags
class_name PaymentTag
extends TableTag

const jinterfaces_PaymentTag = " "
const jclassname_PaymentTag = "admin.tags.PaymentTag"
var logUtil = null
var storeName = null
var propertiesHashMap = null

func jfields_PaymentTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PaymentTag_0():
    super.jinit_TableTag_0()
    self.jfields_PaymentTag()
    setTagHelperFactory_1(PaymentHelperFactory.new().jinit_PaymentHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(PaymentHelperFactory.new().jinit_PaymentHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setStoreName_1(value):
    self.storeName = value

func select_0():
    while true:
        var anyType = PaymentHelperFactory.new().jinit_PaymentHelperFactory_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("select", null)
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
        var error = "Failed to select Payment"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "selectPayment()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        if isEnabled_0():
            self.propertiesHashMap = StdUtil.getInstance_0().createHashMap_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.propertiesHashMap.put_2(StoreFrontData.getInstance_0().NAME, self.storeName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (getCommand_0() != null):
                if (J.d_compareTo_1(getCommand_0(), PaymentData.SELECT) == 0):
                    var output = select_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGEXTRAOUTPUT):
                        self.pageContext.getOut_0().print_1((J.jstrs(output) + J.jstrs("<br />")))
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return self.EVAL_BODY_INCLUDE
                else:
                    var jreturnN68460 = super.doStartTag_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return jreturnN68460
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(PaymentTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(PaymentTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(PaymentTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

