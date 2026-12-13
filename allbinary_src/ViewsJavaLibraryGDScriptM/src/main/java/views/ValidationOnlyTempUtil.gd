# Generated Code Do Not Modify
# package views
class_name ValidationOnlyTempUtil
extends JObject

const jinterfaces_ValidationOnlyTempUtil = " "
const jclassname_ValidationOnlyTempUtil = "views.ValidationOnlyTempUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_ValidationOnlyTempUtil()
    return instance
static func jset_instance(value):
    jclinit_ValidationOnlyTempUtil()
    instance = value
    return value

static var jclinitstate_ValidationOnlyTempUtil = false
static func jclinit_ValidationOnlyTempUtil():
    if jclinitstate_ValidationOnlyTempUtil:
        return
    jclinitstate_ValidationOnlyTempUtil = true
    instance = ValidationOnlyTempUtil.new().jinit_ValidationOnlyTempUtil_0()

func jfields_ValidationOnlyTempUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_ValidationOnlyTempUtil()
    return ValidationOnlyTempUtil.instance

func jinit_ValidationOnlyTempUtil_0():
    jclinit_ValidationOnlyTempUtil()
    super.jinit_JObject_0()
    self.jfields_ValidationOnlyTempUtil()
    pass
    return self

func view_1(validationComponentInterface):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(validationComponentInterface.getTransformInfoInterface_0().getName_0())), self, "view()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67786 = StringUtil.getInstance_0().EMPTY_STRING
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67786
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

