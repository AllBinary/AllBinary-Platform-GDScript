# Generated Code Do Not Modify
# package admin.taghelpers
class_name AuthenticationRequestHelperFactory
extends TagHelperFactory

const jinterfaces_AuthenticationRequestHelperFactory = " "
const jclassname_AuthenticationRequestHelperFactory = "admin.taghelpers.AuthenticationRequestHelperFactory"
var logUtil = null

func jfields_AuthenticationRequestHelperFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AuthenticationRequestHelperFactory_0():
    super.jinit_TagHelperFactory_0()
    self.jfields_AuthenticationRequestHelperFactory()
    pass
    return self

func getInstance_2_HashMap_PageContext(hashMap, pageContext):
    while true:
        var jreturnN67257 = AuthenticationRequestHelper.new().jinit_AuthenticationRequestHelper_2(hashMap, pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67257
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_2_HashMap_HttpServletRequest(hashMap, httpServletRequest):
    while true:
        var jreturnN67556 = AuthenticationRequestHelper.new().jinit_AuthenticationRequestHelper_2(hashMap, httpServletRequest)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67556
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

