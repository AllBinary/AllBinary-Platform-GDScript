# Generated Code Do Not Modify
# package org.allbinary.logic.io
class_name CloudStreamUtil
extends JObject

const jinterfaces_CloudStreamUtil = " "
const jclassname_CloudStreamUtil = "org.allbinary.logic.io.CloudStreamUtil"
var logUtil = null
static var instance = null
static func jget_instance():
    jclinit_CloudStreamUtil()
    return instance
static func jset_instance(value):
    jclinit_CloudStreamUtil()
    instance = value
    return value

static var jclinitstate_CloudStreamUtil = false
static func jclinit_CloudStreamUtil():
    if jclinitstate_CloudStreamUtil:
        return
    jclinitstate_CloudStreamUtil = true
    instance = CloudStreamUtil.new().jinit_CloudStreamUtil_0()

func jfields_CloudStreamUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CloudStreamUtil_0():
    jclinit_CloudStreamUtil()
    super.jinit_JObject_0()
    self.jfields_CloudStreamUtil()
    return self

static func getInstance_0():
    jclinit_CloudStreamUtil()
    return CloudStreamUtil.instance

func getFile_1(file):
    var inputStream = AbFileInputStream.createFromAbFile_1(file)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var available = inputStream.available_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (available > 0):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Cloud File Bytes: ") + J.jstr(available)), self, "processRequest()")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return inputStream

func getFileAnyWhere_1(file):
    var inputStream = AbFileLocalInputStream.new().jinit_AbFileLocalInputStream_1(file)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var available = inputStream.available_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (available > 0):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Local File Bytes: ") + J.jstr(available)), self, "processRequest()")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        inputStream = AbFileInputStream.createFromAbFile_1(file)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        available = inputStream.available_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (available > 0):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
                self.logUtil.putF_3((J.jstrs("Cloud File Bytes: ") + J.jstr(available)), self, "processRequest()")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return inputStream

func getFileLocal_1(file):
    var inputStream = AbFileLocalInputStream.new().jinit_AbFileLocalInputStream_1(file)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var available = inputStream.available_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (available > 0):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Local File Bytes: ") + J.jstr(available)), self, "processRequest()")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return inputStream

