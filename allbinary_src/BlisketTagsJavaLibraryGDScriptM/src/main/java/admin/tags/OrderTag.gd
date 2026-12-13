# Generated Code Do Not Modify
# package admin.tags
class_name OrderTag
extends CustomTagSupport

const jinterfaces_OrderTag = " "
const jclassname_OrderTag = "admin.tags.OrderTag"
var logUtil = null
var command = null
var storeName = null
var propertiesHashMap = null

func jfields_OrderTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_OrderTag_0():
    super.jinit_CustomTagSupport_0()
    self.jfields_OrderTag()
    pass
    return self

func setCommand_1(command):
    self.command = command

func setStoreName_1(value):
    self.storeName = value

func process_0():
    while true:
        var anyType = OrderHelperFactory.new().jinit_OrderHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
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
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to Process Order: "
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func setPaymentGateway_0():
    while true:
        var anyType = OrderHelperFactory.new().jinit_OrderHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("setPaymentGateway", null)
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
        var error = "Failed to setPaymentGateway for Order"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setPaymentGateway()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        if (self.command != null):
            self.propertiesHashMap = StdUtil.getInstance_0().createHashMap_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.propertiesHashMap.put_2(StoreFrontData.getInstance_0().NAME, self.storeName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.s_compareTo_1(self.command, GLOBALS2.PROCESS) == 0):
                process_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.s_compareTo_1(self.command, J.d_toString_0(PaymentGatewayData.NAME)) == 0):
                if J.jsame(setPaymentGateway_0(), true):
                    return TagSupport.EVAL_BODY_INCLUDE
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return TagSupport.SKIP_BODY
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(OrderTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(OrderTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

