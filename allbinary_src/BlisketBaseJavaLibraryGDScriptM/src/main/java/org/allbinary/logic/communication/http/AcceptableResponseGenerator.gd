# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http
class_name AcceptableResponseGenerator
extends JObject

const jinterfaces_AcceptableResponseGenerator = " "
const jclassname_AcceptableResponseGenerator = "org.allbinary.logic.communication.http.AcceptableResponseGenerator"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_AcceptableResponseGenerator()
    return instance
static func jset_instance(value):
    jclinit_AcceptableResponseGenerator()
    instance = value
    return value

static var jclinitstate_AcceptableResponseGenerator = false
static func jclinit_AcceptableResponseGenerator():
    if jclinitstate_AcceptableResponseGenerator:
        return
    jclinitstate_AcceptableResponseGenerator = true
    instance = AcceptableResponseGenerator.new().jinit_AcceptableResponseGenerator_0()

func jfields_AcceptableResponseGenerator():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_AcceptableResponseGenerator()
    return AcceptableResponseGenerator.instance

func jinit_AcceptableResponseGenerator_0():
    jclinit_AcceptableResponseGenerator()
    super.jinit_JObject_0()
    self.jfields_AcceptableResponseGenerator()
    pass
    return self

func get_1(httpServletRequest):
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var acceptableResponseUtil = AcceptableResponseUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var acceptable = httpServletRequest.getHeader_1("accept")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = acceptableResponseUtil.getTagName_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTP):
            self.logUtil.putF_3((J.jstrs("Request Type: ") + J.jstrs(acceptable)), self, commonStrings.GET)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (acceptable != null):
            var size = acceptableResponseUtil.size_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var index = 0
                while (index < size):
                    if (J.s_compareTo_1(acceptable, acceptableResponseUtil.get_1(index)) == 0):
                        result = acceptableResponseUtil.getTagName_1(index)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    index = J.jint(index + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTP):
            self.logUtil.putF_3((J.jstrs("Response Type: ") + J.jstrs(result)), self, commonStrings.GET)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPERROR):
            self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.GET, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

