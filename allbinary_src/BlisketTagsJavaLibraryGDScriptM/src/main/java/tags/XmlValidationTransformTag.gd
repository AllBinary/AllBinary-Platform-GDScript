# Generated Code Do Not Modify
# package tags
class_name XmlValidationTransformTag
extends TransformTag

const jinterfaces_XmlValidationTransformTag = " "
const jclassname_XmlValidationTransformTag = "tags.XmlValidationTransformTag"
var logUtil = null

func jfields_XmlValidationTransformTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_XmlValidationTransformTag_0():
    super.jinit_TransformTag_0()
    self.jfields_XmlValidationTransformTag()
    pass
    return self

func isValid_0():
    while true:
        var helperClass = J.d_getClass_0(getHelper_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2(self.commonStrings.IS_VALID, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(getHelper_0(), null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67455 = J.d_booleanValue_0(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67455
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.IS_VALID, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        JThrowable.jraise(e)
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func doStartTag_0():
    while true:
        setHelper_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if isValid_0():
            super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return self.EVAL_BODY_INCLUDE
        else:
            super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            return self.SKIP_BODY
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(XmlValidationTransformTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(XmlValidationTransformTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

