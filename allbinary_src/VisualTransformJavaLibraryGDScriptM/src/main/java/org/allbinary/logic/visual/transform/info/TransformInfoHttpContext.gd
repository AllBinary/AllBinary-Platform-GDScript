# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoHttpContext
extends TransformInfoHttp

const jinterfaces_TransformInfoHttpContext = " "
const jclassname_TransformInfoHttpContext = "org.allbinary.logic.visual.transform.info.TransformInfoHttpContext"
var logUtil = null

func jfields_TransformInfoHttpContext():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TransformInfoHttpContext_3(databaseHashMap, propertiesHashMap, pageContext):
    super.jinit_TransformInfoHttp_3(databaseHashMap, propertiesHashMap, pageContext)
    self.jfields_TransformInfoHttpContext()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1("Database HashMap: ")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1(J.d_toString_0(databaseHashMap))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1("\nProperties HashMap: ")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        stringBuffer.append_1(J.d_toString_0(propertiesHashMap))
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setStoreName_1(StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoHttpContext_2(propertiesHashMap, pageContext):
    super.jinit_TransformInfoHttp_2(propertiesHashMap, pageContext)
    self.jfields_TransformInfoHttpContext()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Properties HashMap: ") + J.jstrs(J.d_toString_0(propertiesHashMap))), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setStoreName_1(StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getPath_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(URLGLOBALS.getMainPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().INSTALLPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func getTemplateFilePath_0():
    return AbPath.new().jinit_AbPath_2(getPath_0(), getTemplateFile_0())

func getObjectConfigFilePath_0():
    return AbPath.new().jinit_AbPath_2(getPath_0(), getObjectConfigFile_0())

func getDataFilePath_0():
    return AbPath.new().jinit_AbPath_2(getPath_0(), getDataFile_0())

