# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoHttpStore
extends TransformInfoHttp

const jinterfaces_TransformInfoHttpStore = " TransformInfoHttpStoreInterface "
const jclassname_TransformInfoHttpStore = "org.allbinary.logic.visual.transform.info.TransformInfoHttpStore"
var logUtil = null

func jfields_TransformInfoHttpStore():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TransformInfoHttpStore_2(propertiesHashMap, pageContext):
    super.jinit_TransformInfoHttp_3(propertiesHashMap, pageContext, true)
    self.jfields_TransformInfoHttpStore()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Properties HashMap: ") + J.jstrs(J.d_toString_0(propertiesHashMap))), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoHttpStore_3_HashMap_HashMap_PageContext(databaseHashMap, propertiesHashMap, pageContext):
    super.jinit_TransformInfoHttp_3(databaseHashMap, propertiesHashMap, pageContext)
    self.jfields_TransformInfoHttpStore()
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
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "Constructor(HashMap, HashMap , PageContext)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setStoreName_1(databaseHashMap.get_1(StoreFrontData.getInstance_0().NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoHttpStore_3_StoreFrontInterface_HashMap_PageContext(storeFrontInterface, propertiesHashMap, pageContext):
    super.jinit_TransformInfoHttp_2(propertiesHashMap, pageContext)
    self.jfields_TransformInfoHttpStore()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Properties HashMap: ") + J.jstrs(J.d_toString_0(propertiesHashMap))), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setStoreName_1(storeFrontInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getPath_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(URLGLOBALS.getMainPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)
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

func setStoreName_1(value):
    super.setStoreName_1(value)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getStoreName_0():
    return super.getStoreName_0()

