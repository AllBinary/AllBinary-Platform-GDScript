# Generated Code Do Not Modify
# package admin.tags
class_name CustomLoaderTag
extends CustomTagSupport

const jinterfaces_CustomLoaderTag = " "
const jclassname_CustomLoaderTag = "admin.tags.CustomLoaderTag"
var logUtil = null
var command = null
var webappPath = null
var propertiesHashMap = null

func jfields_CustomLoaderTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CustomLoaderTag_0():
    super.jinit_CustomTagSupport_0()
    self.jfields_CustomLoaderTag()
    pass
    return self

func setCommand_1(command):
    self.command = command

func setWebappPath_1(value):
    self.webappPath = value

func setCustomLoaderWebappPath_0():
    while true:
        var anyType = CustomLoaderHelperFactory.new().jinit_CustomLoaderHelperFactory_0().getInstance_2(self.propertiesHashMap, self.pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var helperClass = J.d_getClass_0(anyType)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var methodParams = [J.d_getClass_0(self.webappPath)]
        if JThrowable.any_pending and JThrowable.pending != null: break
        var methodArgs = [self.webappPath]
        var setMethod = helperClass.getMethod_2("setWebappPath", methodParams)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setMethod.invoke_2(anyType, methodArgs)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setCustomLoaderWebappPath()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func doStartTag_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
            self.logUtil.putF_3(self.commonStrings.START, self, self.tagStrings.DO_START_TAG)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.command != null):
            self.propertiesHashMap = StdUtil.getInstance_0().createHashMap_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.s_compareTo_1(self.command, GLOBALS2.SET) == 0):
                setCustomLoaderWebappPath_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jstaticof(CustomLoaderTag, "SKIP_BODY")
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(CustomLoaderTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(CustomLoaderTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

