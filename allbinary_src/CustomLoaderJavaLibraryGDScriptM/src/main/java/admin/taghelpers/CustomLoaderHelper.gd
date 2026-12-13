# Generated Code Do Not Modify
# package admin.taghelpers
class_name CustomLoaderHelper
extends JObject

const jinterfaces_CustomLoaderHelper = " "
const jclassname_CustomLoaderHelper = "admin.taghelpers.CustomLoaderHelper"
var logUtil = null
var commonStrings = null

func jfields_CustomLoaderHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_CustomLoaderHelper_2(hashMap, pageContext):
    super.jinit_JObject_0()
    self.jfields_CustomLoaderHelper()
    pass
    return self

func jinit_CustomLoaderHelper_0():
    super.jinit_JObject_0()
    self.jfields_CustomLoaderHelper()
    pass
    return self

func getWebappPath_0():
    while true:
        var jreturnN67763 = URLGLOBALS.getWebappPath_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67763
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func setWebappPath_1(path):
    while true:
        var urlGlobals = AppUrlGlobals.new().jinit_AppUrlGlobals_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        urlGlobals.setWebappPath_1(path)
        if JThrowable.any_pending and JThrowable.pending != null: break
        URLGLOBALS.init_1(urlGlobals)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "setWebappPath()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

