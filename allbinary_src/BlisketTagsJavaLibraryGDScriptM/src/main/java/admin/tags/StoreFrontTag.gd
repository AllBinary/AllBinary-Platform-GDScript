# Generated Code Do Not Modify
# package admin.tags
class_name StoreFrontTag
extends CustomTagSupport

const jinterfaces_StoreFrontTag = " "
const jclassname_StoreFrontTag = "admin.tags.StoreFrontTag"
var logUtil = null
var command = null
var storeName = null
var propertiesHashMap = null

func jfields_StoreFrontTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StoreFrontTag_0():
    super.jinit_CustomTagSupport_0()
    self.jfields_StoreFrontTag()
    pass
    return self

func setCommand_1(command):
    self.command = command

func setStoreName_1(value):
    self.storeName = value

func getCurrentLocation_0():
    while true:
        var anyType = StoreFrontHelperFactory.new().jinit_StoreFrontHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = J.d_getClass_0(anyType).getMethod_2("getCurrentLocation", null)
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
        var error = "Failed to retrieve current location"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getCurrentLocation()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getCurrentHomeLocation_0():
    while true:
        var anyType = StoreFrontHelperFactory.new().jinit_StoreFrontHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = J.d_getClass_0(anyType).getMethod_2("getCurrentHomeLocation", null)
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
        var error = "Failed to retrieve current home location"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getCurrentHomeLocation()", e)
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
            if (J.s_compareTo_1(self.command, GLOBALS2.GETCURRENTLOCATION) == 0):
                self.pageContext.getOut_0().print_1(getCurrentLocation_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif (J.s_compareTo_1(self.command, GLOBALS2.GETCURRENTHOMELOCATION) == 0):
                self.pageContext.getOut_0().print_1(getCurrentHomeLocation_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(StoreFrontTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(StoreFrontTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(StoreFrontTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

