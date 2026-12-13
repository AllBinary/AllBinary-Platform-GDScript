# Generated Code Do Not Modify
# package admin.tags
class_name ShippingTag
extends CustomTagSupport

const jinterfaces_ShippingTag = " "
const jclassname_ShippingTag = "admin.tags.ShippingTag"
var logUtil = null
var command = null
var storeName = null
var propertiesHashMap = null

func jfields_ShippingTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ShippingTag_0():
    super.jinit_CustomTagSupport_0()
    self.jfields_ShippingTag()
    pass
    return self

func setCommand_1(command):
    self.command = command

func setStoreName_1(value):
    self.storeName = value

func setShippingType_0():
    while true:
        var anyType = ShippingHelperFactory.new().jinit_ShippingHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var addressHelperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("setShippingType", null)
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
        var error = "Failed to view Shipping Type"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setShippingType()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        if (self.command != null):
            self.propertiesHashMap = StdUtil.getInstance_0().createHashMap_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.propertiesHashMap.put_2(StoreFrontData.getInstance_0().NAME, self.storeName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.s_compareTo_1(self.command, GLOBALS2.SETSHIPPINGTYPE) == 0):
                setShippingType_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(ShippingTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(ShippingTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(ShippingTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

