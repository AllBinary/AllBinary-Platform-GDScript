# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig
class_name GenericStoreTransformInfoObjectConfig
extends TransformInfoObjectConfig

const jinterfaces_GenericStoreTransformInfoObjectConfig = " "
const jclassname_GenericStoreTransformInfoObjectConfig = "org.allbinary.logic.visual.transform.info.objectConfig.GenericStoreTransformInfoObjectConfig"
var logUtil = null
var abeClientInformation = null

func jfields_GenericStoreTransformInfoObjectConfig():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GenericStoreTransformInfoObjectConfig_2(abeClientInformation, transformInfoInterface):
    super.jinit_TransformInfoObjectConfig_1(transformInfoInterface)
    self.jfields_GenericStoreTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.abeClientInformation = abeClientInformation
    return self

func jinit_GenericStoreTransformInfoObjectConfig_3(abeClientInformation, transformInfoInterface, document):
    super.jinit_TransformInfoObjectConfig_2(transformInfoInterface, document)
    self.jfields_GenericStoreTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.abeClientInformation = abeClientInformation
    setDocument_1(generate_1(toXmlDoc_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_GenericStoreTransformInfoObjectConfig_4(abeClientInformation, transformInfoInterface, name, type):
    super.jinit_TransformInfoObjectConfig_3(transformInfoInterface, name, type)
    self.jfields_GenericStoreTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.abeClientInformation = abeClientInformation
    setDocument_1(generate_1(toXmlDoc_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func generate_1(objectConfigDocument):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        stringBuffer.append_1("TransformInfo: ")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (getTransformInfoInterface_0() != null):
            stringBuffer.append_1(getTransformInfoInterface_0().getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        else:
            stringBuffer.append_1("No Owner!?#@")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "generate()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformInfoHttpStoreInterface = getTransformInfoInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var objectConfigDocumentString = XmlDocumentHelper.toString_1(objectConfigDocument)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var replaceHashMap = createReplaceHashMap_2(transformInfoHttpStoreInterface, objectConfigDocumentString)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return generate_2(objectConfigDocumentString, replaceHashMap)

func createReplaceHashMap_2(transformInfoHttpStoreInterface, objectConfigDocumentString):
    var storeName = transformInfoHttpStoreInterface.getStoreName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = createHashMap_2(transformInfoHttpStoreInterface, objectConfigDocumentString)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var transformInfoObjectConfigData = TransformInfoObjectConfigData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2((transformInfoObjectConfigData.VARKEY + StoreFrontData.getInstance_0().NAME), storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pageName = TransformTemplateCustomizerUtil.getInstance_0().getPageNameHack_2(getTransformInfoInterface_0().getName_0(), storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2((transformInfoObjectConfigData.VARKEY + TransformInfoData.getInstance_0().PARTIAL), pageName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func createHashMap_2(transformInfoHttpStoreInterface, objectConfigDocumentString):
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeName = transformInfoHttpStoreInterface.getStoreName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var propertiesHashMap = transformInfoHttpStoreInterface.getPropertiesHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var templateNameOverride = StringUtil.getInstance_0().getNonNull_1(propertiesHashMap.get_1(TransformInfoData.getInstance_0().PARTIAL))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("TemplateNameOverride: ") + J.jstrs(templateNameOverride)), self, "generate()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var templateNameStringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    templateNameStringBuffer.append_1(storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    templateNameStringBuffer.append_1(templateNameOverride)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    templateNameStringBuffer.append_1(CommonSeps.getInstance_0().SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    templateNameStringBuffer.append_1(RootTransformInfoData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var templateNameKey = (TransformInfoObjectConfigData.getInstance_0().VARKEY + TransformInfoData.getInstance_0().OWNER)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (J.s_indexOf_1(objectConfigDocumentString, templateNameKey) != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        var templateInterface = TransformTemplateFactory.getInstance_0().getInstance_4(self.abeClientInformation, J.d_toString_0(templateNameStringBuffer), transformInfoHttpStoreInterface.getPropertiesHashMap_0(), transformInfoHttpStoreInterface.getPageContext_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var selectedTemplate = templateInterface.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        hashMap.put_2(templateNameKey, selectedTemplate)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func generate_2(objectConfigDocumentString, hashMap):
    var replace = Replace.new().jinit_Replace_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var newObjectConfigDocument = DomDocumentHelper.create_1(replace.all_1(objectConfigDocumentString))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Final ObjectConfig: ") + J.jstrs(XmlDocumentHelper.toString_1(newObjectConfigDocument))), self, "generate()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newObjectConfigDocument

