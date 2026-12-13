# Generated Code Do Not Modify
# package admin.tags
class_name OrderHistoryTag
extends TableTag

const jinterfaces_OrderHistoryTag = " "
const jclassname_OrderHistoryTag = "admin.tags.OrderHistoryTag"
var logUtil = null
var status = null

func jfields_OrderHistoryTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_OrderHistoryTag_0():
    super.jinit_TableTag_0()
    self.jfields_OrderHistoryTag()
    setTagHelperFactory_1(OrderHistoryHelperFactory.new().jinit_OrderHistoryHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(OrderHistoryRequestHelperFactory.new().jinit_OrderHistoryRequestHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setStatus_1(value):
    self.status = value

func setOrderStatus_0():
    while true:
        var request = self.pageContext.getRequest_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var anyType = OrderHistoryRequestHelperFactory.new().jinit_OrderHistoryRequestHelperFactory_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.status == null):
            var helperClass = J.d_getClass_0(anyType)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var method = helperClass.getMethod_2("setOrderStatus", null)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var result = method.invoke_2(anyType, null)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return result
        else:
            var helperClass = J.d_getClass_0(anyType)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var methodParams = [J.d_getClass_0(self.status)]
            if JThrowable.any_pending and JThrowable.pending != null: break
            var method = helperClass.getMethod_2("setOrderStatus", methodParams)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var methodArgs = [self.status]
            var result = method.invoke_2(anyType, methodArgs)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return result
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to set Order Status"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setOrderStatus()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        if isEnabled_0():
            if (getCommand_0() != null):
                getPropertiesHashMap_0().put_2(OrderHistoryData.STATUS, self.status)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (J.d_compareTo_1(getCommand_0(), OrderHistoryData.SETSTATUS) == 0):
                    setOrderStatus_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    var jreturnN68632 = super.doStartTag_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return jreturnN68632
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(OrderHistoryTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(OrderHistoryTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(OrderHistoryTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

