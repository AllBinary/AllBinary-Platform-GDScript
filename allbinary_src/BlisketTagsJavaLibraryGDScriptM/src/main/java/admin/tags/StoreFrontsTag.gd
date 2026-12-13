# Generated Code Do Not Modify
# package admin.tags
class_name StoreFrontsTag
extends TableTag

const jinterfaces_StoreFrontsTag = " "
const jclassname_StoreFrontsTag = "admin.tags.StoreFrontsTag"
var logUtil = null

func jfields_StoreFrontsTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StoreFrontsTag_0():
    super.jinit_TableTag_0()
    self.jfields_StoreFrontsTag()
    setTagHelperFactory_1(StoreFrontsHelperFactory.new().jinit_StoreFrontsHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTagRequestHelperFactory_1(StoreFrontsRequestHelperFactory.new().jinit_StoreFrontsRequestHelperFactory_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func generateSelect_0():
    while true:
        var anyType = getTagHelperFactoryInterface_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = J.d_getClass_0(anyType).getMethod_2("generateSelect", null)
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
        var error = "Failed to generate storefronts select"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "generateSelect()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func install_0():
    while true:
        var anyType = getTagRequestHelperFactoryInterface_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = J.d_getClass_0(anyType).getMethod_2("install", null)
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
        var error = "Failed to generate storefronts select"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "generateSelect()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func sendStoreCreatedEmails_0():
    while true:
        var anyType = getTagRequestHelperFactoryInterface_0().getInstance_2(getPropertiesHashMap_0(), self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = J.d_getClass_0(anyType).getMethod_2("sendStoreCreatedEmails", null)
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
        var error = "Failed to send email"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "sendStoreCreatedEmails()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return error
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        if isEnabled_0():
            if (getCommand_0() != null):
                var storeFrontData = StoreFrontData.getInstance_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (J.d_compareTo_1(getCommand_0(), storeFrontData.SELECT) == 0):
                    self.pageContext.getOut_0().print_1(generateSelect_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif (J.d_compareTo_1(getCommand_0(), storeFrontData.INSTALL) == 0):
                    getPropertiesHashMap_0().put_2("current", getCurrent_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    getPropertiesHashMap_0().put_2("total", getTotal_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if J.jsame(J.d_intValue_0(getCurrent_0()), J.d_intValue_0(getTotal_0())):
                        return TagSupport.EVAL_BODY_INCLUDE
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    install_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                elif (J.d_compareTo_1(getCommand_0(), storeFrontData.INSTALL_COMPLETE) == 0):
                    sendStoreCreatedEmails_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                else:
                    var jreturnN69189 = super.doStartTag_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    return jreturnN69189
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(StoreFrontsTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(StoreFrontsTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(StoreFrontsTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

