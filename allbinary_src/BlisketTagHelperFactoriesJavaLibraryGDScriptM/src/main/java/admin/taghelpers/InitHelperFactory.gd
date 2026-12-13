# Generated Code Do Not Modify
# package admin.taghelpers
class_name InitHelperFactory
extends TagHelperFactory

const jinterfaces_InitHelperFactory = " "
const jclassname_InitHelperFactory = "admin.taghelpers.InitHelperFactory"
var logUtil = null

func jfields_InitHelperFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_InitHelperFactory_0():
    super.jinit_TagHelperFactory_0()
    self.jfields_InitHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    while true:
        var jreturnN67232 = InitHelper.new().jinit_InitHelper_2(hashMap, pageContext)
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

