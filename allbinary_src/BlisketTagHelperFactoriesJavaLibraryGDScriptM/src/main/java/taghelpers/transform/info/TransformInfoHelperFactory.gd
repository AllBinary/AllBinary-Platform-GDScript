# Generated Code Do Not Modify
# package taghelpers.transform.info
class_name TransformInfoHelperFactory
extends TagHelperFactory

const jinterfaces_TransformInfoHelperFactory = " "
const jclassname_TransformInfoHelperFactory = "taghelpers.transform.info.TransformInfoHelperFactory"
var logUtil = null

func jfields_TransformInfoHelperFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TransformInfoHelperFactory_0():
    super.jinit_TagHelperFactory_0()
    self.jfields_TransformInfoHelperFactory()
    pass
    return self

func getInstance_2(hashMap, pageContext):
    while true:
        var jreturnN67257 = TransformInfoHelper.new().jinit_TransformInfoHelper_2(hashMap, pageContext)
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

