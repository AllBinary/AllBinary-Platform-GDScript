# Generated Code Do Not Modify
# package tags
class_name ValidationTransformTag
extends TransformTag

const jinterfaces_ValidationTransformTag = " "
const jclassname_ValidationTransformTag = "tags.ValidationTransformTag"
var logUtil = null
var xslFile = null
var logic = false

func jfields_ValidationTransformTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ValidationTransformTag_0():
    super.jinit_TransformTag_1(ValidatedViewHelperFactory.new().jinit_ValidatedViewHelperFactory_0())
    self.jfields_ValidationTransformTag()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logic = true
    return self

func setXsl_1(value):
    self.xslFile = value
    setTemplateFile_1(self.xslFile)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setLogic_1(logic):
    self.logic = logic

func isValid_0():
    while true:
        var helperClass = J.d_getClass_0(getHelper_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = helperClass.getMethod_2(self.commonStrings.IS_VALID, null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(getHelper_0(), null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67800 = J.d_booleanValue_0(result)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67800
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

func validationInfo_0():
    while true:
        var addressHelperClass = J.d_getClass_0(getHelper_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var method = addressHelperClass.getMethod_2("validationInfo", null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = method.invoke_2(getHelper_0(), null)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "validationInfo()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func doStartTag_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var request = self.pageContext.getRequest_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("ValidationViewTag Start For: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("\nView FIle: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(getObjectFile_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("\nRequest URI: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(request.getRequestURI_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.tagStrings.DO_START_TAG)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        setHelper_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if isValid_0():
            super.doStartTag_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("View File: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(getObjectFile_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("\nLogic includes body if true=")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.appendboolean_1(self.logic)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.tagStrings.DO_START_TAG)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            if self.logic:
                return J.jstaticof(ValidationTransformTag, "EVAL_BODY_INCLUDE")
            else:
                return J.jstaticof(ValidationTransformTag, "SKIP_BODY")
        else:
            self.pageContext.getOut_0().print_1(validationInfo_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
                var stringBuffer = StringMaker.new().jinit_StringMaker_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("View File: ")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1(getObjectFile_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("\nisValid()=false")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.append_1("\nLogic skips body if true=")
                if JThrowable.any_pending and JThrowable.pending != null: break
                stringBuffer.appendboolean_1(self.logic)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.tagStrings.DO_START_TAG)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            if self.logic:
                return J.jstaticof(ValidationTransformTag, "SKIP_BODY")
            else:
                return J.jstaticof(ValidationTransformTag, "EVAL_BODY_INCLUDE")
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagLicensingRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(ValidationTransformTag, "SKIP_BODY")
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(ValidationTransformTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func doEndTag_0():
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
        self.logUtil.putF_3("Tag Ended", self, "doEndTag")
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    self.logic = true
    return super.doEndTag_0()

