# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
class_name HttpRequestUtil
extends JObject

const jinterfaces_HttpRequestUtil = " "
const jclassname_HttpRequestUtil = "org.allbinary.logic.communication.http.request.HttpRequestUtil"
static var instance = null
static func jget_instance():
    jclinit_HttpRequestUtil()
    return instance
static func jset_instance(value):
    jclinit_HttpRequestUtil()
    instance = value
    return value

static var jclinitstate_HttpRequestUtil = false
static func jclinit_HttpRequestUtil():
    if jclinitstate_HttpRequestUtil:
        return
    jclinitstate_HttpRequestUtil = true
    instance = HttpRequestUtil.new().jinit_HttpRequestUtil_0()

func jfields_HttpRequestUtil():
    return self

static func getInstance_0():
    jclinit_HttpRequestUtil()
    return HttpRequestUtil.instance

func jinit_HttpRequestUtil_0():
    jclinit_HttpRequestUtil()
    super.jinit_JObject_0()
    self.jfields_HttpRequestUtil()
    pass
    return self

func getLastSeparatorIndex_1(requestPath):
    var beginIndex = J.s_lastIndexOf_1(requestPath, AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if (beginIndex < 0):
        beginIndex = J.s_lastIndexOf_1(requestPath, "\\")
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return beginIndex

func generateFileName_1(requestPath):
    var beginIndex = getLastSeparatorIndex_1(requestPath)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (beginIndex < 0):
        return requestPath
    else:
        return J.s_substring_1(requestPath, (((int(beginIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

