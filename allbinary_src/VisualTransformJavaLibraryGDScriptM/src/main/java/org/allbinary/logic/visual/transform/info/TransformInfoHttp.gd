# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoHttp
extends TransformInfo

const jinterfaces_TransformInfoHttp = " TransformInfoHttpInterface "
const jclassname_TransformInfoHttp = "org.allbinary.logic.visual.transform.info.TransformInfoHttp"
var logUtil = null
var abContext = null

func jfields_TransformInfoHttp():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TransformInfoHttp_3_HashMap_PageContext_boolean(propertiesHashMap, pageContext, crud):
    super.jinit_TransformInfo_0()
    self.jfields_TransformInfoHttp()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.abContext = AbContext.new().jinit_AbContext_2(propertiesHashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Properties HashMap: ") + J.jstrs(J.d_toString_0(propertiesHashMap))), self, "Constructor(HashMap, PageContext, boolean)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    override_1(propertiesHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoHttp_3_HttpServletRequest_HashMap_PageContext(request, propertiesHashMap, pageContext):
    super.jinit_TransformInfo_0()
    self.jfields_TransformInfoHttp()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.abContext = AbContext.new().jinit_AbContext_2(propertiesHashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Properties HashMap: ") + J.jstrs(J.d_toString_0(propertiesHashMap))), self, "Constructor(HttpServletRequest, HashMap, PageContext)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    set_1(RequestParams.new().jinit_RequestParams_1(request).toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    override_1(propertiesHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoHttp_3_HashMap_HashMap_PageContext(databaseHashMap, propertiesHashMap, pageContext):
    super.jinit_TransformInfo_0()
    self.jfields_TransformInfoHttp()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.abContext = AbContext.new().jinit_AbContext_2(propertiesHashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Properties HashMap: ") + J.jstrs(J.d_toString_0(propertiesHashMap))), self, "Constructor(HashMap, HashMap, PageContext)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    set_1(databaseHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoHttp_2(propertiesHashMap, pageContext):
    super.jinit_TransformInfo_0()
    self.jfields_TransformInfoHttp()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.abContext = AbContext.new().jinit_AbContext_2(propertiesHashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Properties HashMap: ") + J.jstrs(J.d_toString_0(propertiesHashMap))), self, "Constructor(HashMap, PageContext)")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    set_1(propertiesHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoHttp_1(parentViewOfThisTransformInfoInterface):
    super.jinit_TransformInfo_0()
    self.jfields_TransformInfoHttp()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.abContext = AbContext.new().jinit_AbContext_2(parentViewOfThisTransformInfoInterface.getPropertiesHashMap_0(), parentViewOfThisTransformInfoInterface.getPageContext_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func set_1(hashMap):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Properties HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "set()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var transformInfoData = TransformInfoData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setName_1(hashMap.get_1(transformInfoData.NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setStoreName_1(hashMap.get_1(StoreFrontData.getInstance_0().NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setObjectFile_1(hashMap.get_1(transformInfoData.OBJECTFILENAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setObject_1(hashMap.get_1(transformInfoData.OBJECT))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var stringValidationUtil = StringValidationUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var objectConfigString = hashMap.get_1(transformInfoData.OBJECTCONFIG)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if stringValidationUtil.isValidRequired_3(objectConfigString, 10, AbSqlData.MAXBLOB):
        setObjectConfig_1(objectConfigString)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        setObjectConfig_1(J.d_toString_0(TransformInfoObjectConfig.new().jinit_TransformInfoObjectConfig_1(self)))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not stringValidationUtil.isEmpty_1(hashMap.get_1(transformInfoData.OBJECTCONFIGFILENAME))):
        setObjectConfigFile_1(hashMap.get_1(transformInfoData.OBJECTCONFIGFILENAME))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    setTemplateFile_1(hashMap.get_1(transformInfoData.TEMPLATEFILENAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setTemplate_1(hashMap.get_1(transformInfoData.TEMPLATE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setDataFile_1(hashMap.get_1(transformInfoData.DATAFILENAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setData_1(hashMap.get_1(transformInfoData.DATA))
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORY):
        self.logUtil.putF_3(log_0(), self, "set()")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getWeblisketSession_0():
    return self.abContext.getWeblisketSession_0()

func getPageContext_0():
    return self.abContext.getPageContext_0()

func getPropertiesHashMap_0():
    return self.abContext.getPropertiesHashMap_0()

func getTemplateFilePath_0():
    return AbPath.new().jinit_AbPath_2((J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstr(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)), getTemplateFile_0())

func getObjectConfigFilePath_0():
    return AbPath.new().jinit_AbPath_2((J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstr(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)), getObjectConfigFile_0())

func getDataFilePath_0():
    return AbPath.new().jinit_AbPath_2((J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstr(FREEBLISKET_PATH_GLOBALS.getInstance_0().XSLPATH)), getDataFile_0())

