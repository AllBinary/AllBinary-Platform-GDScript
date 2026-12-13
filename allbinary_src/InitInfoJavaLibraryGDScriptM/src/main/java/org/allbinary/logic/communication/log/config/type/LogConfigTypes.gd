# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type
class_name LogConfigTypes
extends JObject

const jinterfaces_LogConfigTypes = " "
const jclassname_LogConfigTypes = "org.allbinary.logic.communication.log.config.type.LogConfigTypes"
static var JSP_ERROR_NO_FUNCTION = "in JSP Not In Function"
static func jget_JSP_ERROR_NO_FUNCTION():
    jclinit_LogConfigTypes()
    return JSP_ERROR_NO_FUNCTION
static func jset_JSP_ERROR_NO_FUNCTION(value):
    jclinit_LogConfigTypes()
    JSP_ERROR_NO_FUNCTION = value
    return value
static var LOGGING = null
static func jget_LOGGING():
    jclinit_LogConfigTypes()
    return LOGGING
static func jset_LOGGING(value):
    jclinit_LogConfigTypes()
    LOGGING = value
    return value

static var jclinitstate_LogConfigTypes = false
static func jclinit_LogConfigTypes():
    if jclinitstate_LogConfigTypes:
        return
    jclinitstate_LogConfigTypes = true
    LOGGING = BasicArrayListD.new().jinit_BasicArrayListD_0()
    jstaticinit0()

func jfields_LogConfigTypes():
    return self

static func jstaticinit0():
    LogConfigTypes.init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func jinit_LogConfigTypes_0():
    jclinit_LogConfigTypes()
    super.jinit_JObject_0()
    self.jfields_LogConfigTypes()
    pass
    return self

static func init_0():
    jclinit_LogConfigTypes()
    while true:
        PreLogUtil.put_3("Initialize LogconfigTypes", "LogConfigTypes", "init()")
        if JThrowable.any_pending and JThrowable.pending != null: break
        LogConfigTypeFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var loggingInitInfo = LoggingInitInfo.new().jinit_LoggingInitInfo_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var logConfigTypeVector = loggingInitInfo.getTypeList_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        PreLogUtil.put_3((J.jstrs("Number Of Log Configs: ") + J.jstr(loggingInitInfo.getNumberOfLogConfigs_0())), "LogConfigTypes", "init()")
        if JThrowable.any_pending and JThrowable.pending != null: break
        PreLogUtil.put_3((J.jstrs("Number Of Log Config Type Names: ") + J.jstr(logConfigTypeVector.size_0())), "LogConfigTypes", "init()")
        if JThrowable.any_pending and JThrowable.pending != null: break
        LogConfigTypes.LOGGING.addAllList_1(logConfigTypeVector)
        if JThrowable.any_pending and JThrowable.pending != null: break
        LogConfigTypes.LOGGING.add_1(LogConfigTypeFactory.getInstance_0().NETBEANS_MODULE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        PreLogUtil.putSE_4("Unable to initialize LogConfigTypes", "LogConfigTypes", "init()", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func getInstance_1(node):
    jclinit_LogConfigTypes()
    var nameValueNode = DomSearchHelper.getNode_2(LogConfigTypeData.getInstance_0().NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var name = DomNodeHelper.getTextNodeValue_1(nameValueNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var descriptionValueNode = DomSearchHelper.getNodeNoThrow_2(LogConfigTypeData.getInstance_0().DESCRIPTION, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (descriptionValueNode != null):
        var description = DomNodeHelper.getTextNodeValue_1(descriptionValueNode)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var availableLogConfigTypes = LogConfigType.jget_availableLogConfigTypes()
    var size = availableLogConfigTypes.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var logConfigType = null
    if true:
        var index = 0
        while (index < size):
            logConfigType = availableLogConfigTypes.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (J.s_compareTo_1(logConfigType.getName_0(), name) == 0):
                return logConfigType
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("No Such LogConfigType: ") + J.jstrs(name))))
    return J.jnil()

