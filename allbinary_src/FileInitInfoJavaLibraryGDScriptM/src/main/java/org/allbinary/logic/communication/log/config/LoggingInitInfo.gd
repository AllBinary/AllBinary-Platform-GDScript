# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config
class_name LoggingInitInfo
extends JObject

const jinterfaces_LoggingInitInfo = " "
const jclassname_LoggingInitInfo = "org.allbinary.logic.communication.log.config.LoggingInitInfo"
static var INITFILENAME = "logConfig.xml"
static func jget_INITFILENAME():
    jclinit_LoggingInitInfo()
    return INITFILENAME
static func jset_INITFILENAME(value):
    jclinit_LoggingInitInfo()
    INITFILENAME = value
    return value
static var PACKAGE = null
static func jget_PACKAGE():
    jclinit_LoggingInitInfo()
    return PACKAGE
static func jset_PACKAGE(value):
    jclinit_LoggingInitInfo()
    PACKAGE = value
    return value
static var logConfigInfoList = null
static func jget_logConfigInfoList():
    jclinit_LoggingInitInfo()
    return logConfigInfoList
static func jset_logConfigInfoList(value):
    jclinit_LoggingInitInfo()
    logConfigInfoList = value
    return value
static var hasRead = false
static func jget_hasRead():
    jclinit_LoggingInitInfo()
    return hasRead
static func jset_hasRead(value):
    jclinit_LoggingInitInfo()
    hasRead = value
    return value

static var jclinitstate_LoggingInitInfo = false
static func jclinit_LoggingInitInfo():
    if jclinitstate_LoggingInitInfo:
        return
    jclinitstate_LoggingInitInfo = true
    PACKAGE = PATH_GLOBALS.getInstance_0().INIT_PATH

func jfields_LoggingInitInfo():
    return self

func jinit_LoggingInitInfo_0():
    jclinit_LoggingInitInfo()
    super.jinit_JObject_0()
    self.jfields_LoggingInitInfo()
    pass
    return self

static func getDoc_0():
    jclinit_LoggingInitInfo()
    var path = (J.jstrs(URLGLOBALS.getWebappPath_0()) + J.jstr(LoggingInitInfo.PACKAGE))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var FILEABPATH = AbPath.new().jinit_AbPath_2(path, LoggingInitInfo.INITFILENAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var file = AbFile.createAbFileFromAbPath_1(FILEABPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var document = DomDocumentHelper.create_1(AbFileLocalInputStream.new().jinit_AbFileLocalInputStream_1(file))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return document

static func write_0():
    jclinit_LoggingInitInfo()
    while true:
        LoggingInitInfo.hasRead = false
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func read_0():
    jclinit_LoggingInitInfo()
    while true:
        var document = LoggingInitInfo.getDoc_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var logConfigsNodeList = document.getElementsByTagName_1(LogConfigsData.getInstance_0().NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var logConfigsNode = logConfigsNodeList.item_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var logConfigNodeVector = DomSearchHelper.getAllNodes_2(LogConfigData.getInstance_0().NAME, logConfigsNode.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        LoggingInitInfo.logConfigInfoList = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = logConfigNodeVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var i = 0
            while (i < size):
                var node = logConfigNodeVector.get_1(i)
                if JThrowable.any_pending and JThrowable.pending != null: break
                var logConfigInfo = LogConfig.new().jinit_LogConfig_1(node)
                if JThrowable.any_pending and JThrowable.pending != null: break
                LoggingInitInfo.logConfigInfoList.add_1(logConfigInfo)
                if JThrowable.any_pending and JThrowable.pending != null: break
                i = J.jint(i + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func setHasRead_1(value):
    jclinit_LoggingInitInfo()
    LoggingInitInfo.hasRead = value

static func updateIfNeeded_0():
    jclinit_LoggingInitInfo()
    if (not LoggingInitInfo.hasRead):
        LoggingInitInfo.read_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        LoggingInitInfo.hasRead = true
        if (LoggingInitInfo.logConfigInfoList == null):
            JThrowable.jraise(Exception.new().jinit_Exception_1("Read Failed"))
            return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isValid_0():
    while true:
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

static func set_1(logConfigInfoVector):
    jclinit_LoggingInitInfo()
    LoggingInitInfo.logConfigInfoList = logConfigInfoVector

static func get_0():
    jclinit_LoggingInitInfo()
    LoggingInitInfo.updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return LoggingInitInfo.logConfigInfoList

static func getTypeNameList_0():
    jclinit_LoggingInitInfo()
    LoggingInitInfo.updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var allLogTypeVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = LoggingInitInfo.logConfigInfoList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var logConfigInfo = LoggingInitInfo.logConfigInfoList.objectArray[index]
            var logTypeVector = logConfigInfo.getTypeVector_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if logConfigInfo.isEnabled_0():
                allLogTypeVector.addAllList_1(logTypeVector)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return allLogTypeVector

static func getTypeList_0():
    jclinit_LoggingInitInfo()
    LoggingInitInfo.updateIfNeeded_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var allLogTypeVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = LoggingInitInfo.logConfigInfoList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var logConfigInfo = LoggingInitInfo.logConfigInfoList.objectArray[index]
            var logTypeVector = logConfigInfo.getTypeVector_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if logConfigInfo.isEnabled_0():
                allLogTypeVector.addAllList_1(logTypeVector)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return allLogTypeVector

func getNumberOfLogConfigs_0():
    return LoggingInitInfo.logConfigInfoList.size_0()

func toString_0():
    while true:
        var document = LoggingInitInfo.getDoc_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70693 = XmlDocumentHelper.toString_1(document)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70693
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return "Error"
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

