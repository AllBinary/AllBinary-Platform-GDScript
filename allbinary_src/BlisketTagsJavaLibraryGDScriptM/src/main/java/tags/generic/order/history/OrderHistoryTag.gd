# Generated Code Do Not Modify
# package tags.generic.order.history
class_name OrderHistoryTag
extends StoreValidationTransformTag

const jinterfaces_OrderHistoryTag = " "
const jclassname_OrderHistoryTag = "tags.generic.order.history.OrderHistoryTag"
var logUtil = null
var status = null

func jfields_OrderHistoryTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_OrderHistoryTag_0():
    super.jinit_StoreValidationTransformTag_0()
    self.jfields_OrderHistoryTag()
    pass
    return self

func setStatus_1(value):
    self.status = value

func setOrderStatus_0():
    while true:
        var anyType = OrderHistoryHelperFactory.new().jinit_OrderHistoryHelperFactory_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var helperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2("setOrderStatus", null)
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
        var error = "Failed to view order table"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setOrderStatus()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        setName_1("Basic Order History View")
        if JThrowable.any_pending and JThrowable.pending != null: break
        setObjectFile_1("views.generic.order.history.ValidationView")
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (getCommand_0() != null):
            if (J.d_compareTo_1(getCommand_0(), OrderHistoryData.SETSTATUS) == 0):
                getPropertiesHashMap_0().put_2(OrderHistoryData.STATUS, self.status)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.pageContext.getOut_0().print_1(setOrderStatus_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.d_compareTo_1(getCommand_0(), GLOBALS2.VIEW) == 0):
                pass
            else:
                JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such View Command: ") + J.jstr(getCommand_0()))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN68364 = super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN68364
        if JThrowable.any_pending and JThrowable.pending != null: break
        JThrowable.jraise(Exception.new().jinit_Exception_1("Command Null"))
        break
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

