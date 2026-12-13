# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoHttpSearch
extends TransformInfoHttp

const jinterfaces_TransformInfoHttpSearch = " "
const jclassname_TransformInfoHttpSearch = "org.allbinary.logic.visual.transform.info.TransformInfoHttpSearch"

func jfields_TransformInfoHttpSearch():
    return self

func jinit_TransformInfoHttpSearch_1(searchRequest):
    super.jinit_TransformInfoHttp_2(searchRequest.getPropertiesHashMap_0(), searchRequest.getPageContext_0())
    self.jfields_TransformInfoHttpSearch()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (searchRequest.getStoreFront_0().getName_0() != null):
        setStoreName_1(searchRequest.getStoreFront_0().getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        setStoreName_1(StringUtil.getInstance_0().EMPTY_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var dataFileName = searchRequest.getXslFile_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTemplateFile_1(dataFileName)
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

