# Generated Code Do Not Modify
# package admin.taghelpers
class_name AdminConfigurationHelperFactory
extends TagHelperFactory

const jinterfaces_AdminConfigurationHelperFactory = " "
const jclassname_AdminConfigurationHelperFactory = "admin.taghelpers.AdminConfigurationHelperFactory"
var logUtil = null

func jfields_AdminConfigurationHelperFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AdminConfigurationHelperFactory_0():
    super.jinit_TagHelperFactory_0()
    self.jfields_AdminConfigurationHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    while true:
        var jreturnN67232 = AdminConfigurationHelper.new().jinit_AdminConfigurationHelper_2(hashMap, pageContext)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67232
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

