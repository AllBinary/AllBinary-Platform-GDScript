# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
class_name TransformInfoBasic
extends AbContext

const jinterfaces_TransformInfoBasic = " TransformInfoHttpInterface "
const jclassname_TransformInfoBasic = "org.allbinary.logic.visual.transform.info.TransformInfoBasic"
var storeFrontInterface = null

func jfields_TransformInfoBasic():
    return self

func jinit_TransformInfoBasic_3(storeFrontInterface, propertiesHashMap, pageContext):
    super.jinit_AbContext_2(propertiesHashMap, pageContext)
    self.jfields_TransformInfoBasic()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.storeFrontInterface = storeFrontInterface
    return self

func getStoreName_0():
    return self.storeFrontInterface.getName_0()

func log_0():
    return self.commonStrings.NOT_IMPLEMENTED

func override_1(hashMap):
    pass

func getName_0():
    return J.jnil()

func getObjectFile_0():
    return J.jnil()

func getObject_0():
    return J.jnil()

func getObjectConfigInterface_0():
    return J.jnil()

func setObjectConfigInterface_1(transformInfoObjectConfigInterface):
    pass

func getTemplateFilePath_0():
    return J.jnil()

func getTemplateFile_0():
    return J.jnil()

func getTemplate_0():
    return J.jnil()

func getDataFilePath_0():
    return J.jnil()

func getDataFile_0():
    return J.jnil()

func getDataDocument_0():
    JThrowable.jraise(Exception.new().jinit_Exception_1(self.commonStrings.NOT_IMPLEMENTED))
    return J.jnil()

func setName_1(value):
    pass

func setStoreName_1(value):
    pass

func setObjectFile_1(value):
    pass

func setObject_1(anyType):
    pass

func setObjectConfigFile_1(value):
    pass

func setTemplateFile_1(value):
    pass

func setTemplate_1(value):
    pass

func setDataFile_1(value):
    pass

func setData_1(value):
    pass

func setChild_0():
    pass

func isChild_0():
    return true

func getImportUriPath_0():
    return J.jnil()

func setImportUriPath_1(importUriPath):
    pass

func getKey_0():
    return J.jnil()

func toVector_0():
    return J.jnil()

func toHashMap_0():
    return J.jnil()

func getWeblisketSession_0():
    return super.getWeblisketSession_0()

func getPageContext_0():
    return super.getPageContext_0()

func getPropertiesHashMap_0():
    return super.getPropertiesHashMap_0()

