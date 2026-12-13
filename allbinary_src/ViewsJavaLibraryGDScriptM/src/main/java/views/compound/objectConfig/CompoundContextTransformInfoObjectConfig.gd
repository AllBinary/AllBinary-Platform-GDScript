# Generated Code Do Not Modify
# package views.compound.objectConfig
class_name CompoundContextTransformInfoObjectConfig
extends GenericStoreTransformInfoObjectConfig

const jinterfaces_CompoundContextTransformInfoObjectConfig = " "
const jclassname_CompoundContextTransformInfoObjectConfig = "views.compound.objectConfig.CompoundContextTransformInfoObjectConfig"
var logUtil = null

func jfields_CompoundContextTransformInfoObjectConfig():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CompoundContextTransformInfoObjectConfig_2(abeClientInformation, transformInfoInterface):
    super.jinit_GenericStoreTransformInfoObjectConfig_2(abeClientInformation, transformInfoInterface)
    self.jfields_CompoundContextTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CompoundContextTransformInfoObjectConfig_3(abeClientInformation, transformInfoInterface, document):
    super.jinit_GenericStoreTransformInfoObjectConfig_3(abeClientInformation, transformInfoInterface, document)
    self.jfields_CompoundContextTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setDocument_1(generate_1(toXmlDoc_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CompoundContextTransformInfoObjectConfig_4(abeClientInformation, transformInfoInterface, name, type):
    super.jinit_GenericStoreTransformInfoObjectConfig_4(abeClientInformation, transformInfoInterface, name, type)
    self.jfields_CompoundContextTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setDocument_1(generate_1(toXmlDoc_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func get_0():
    var storeName = getTransformInfoInterface_0().getStoreName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var httpTransformInfoInterface = getTransformInfoInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var templateNameOverride = StringUtil.getInstance_0().getNonNull_1(httpTransformInfoInterface.getPropertiesHashMap_0().get_1(TransformInfoData.getInstance_0().PARTIAL))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(templateNameOverride)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonSeps.getInstance_0().SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(RootTransformInfoData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var rootComponentInterface = TransformFactory.getInstance_0().getInstance_3(self.abeClientInformation, J.d_toString_0(stringBuffer), getTransformInfoInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var viewVector = getTransformDomNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Root View Called with: ") + J.jstr(viewVector.size_0())), self, "get(transformInfoInterface)")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var rootView = rootComponentInterface.view_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var startXMLHeader = "<xsl:text disable-output-escaping=\"yes\" ><![CDATA["
    var endXMLHeader = "]]></xsl:text>"
    var size = viewVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var objectConfigTransformInfoDomNode = viewVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var templateKey = objectConfigTransformInfoDomNode.getReplaceKey_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var componentInterface = TransformFactory.getInstance_0().getInstance_3(self.abeClientInformation, objectConfigTransformInfoDomNode.getTransformInfoInterface_0().getName_0(), getTransformInfoInterface_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var replacementViewString = componentInterface.view_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            replacementViewString = DocumentToNode.convertDocumentToNodeString_1(replacementViewString)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(startXMLHeader)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(replacementViewString)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(endXMLHeader)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var templateValue = J.d_toString_0(stringBuffer)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
                stringBuffer.delete_2(0, stringBuffer.length_0())
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1("Replacing: ")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(templateKey)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(" with ")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                stringBuffer.append_1(templateValue)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "get()")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var replace = Replace.new().jinit_Replace_2(templateKey, templateValue)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            rootView = replace.all_1(rootView)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("End: Result of a compound view: ") + J.jstrs(rootView)), self, "get()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return rootView

func createInputStream_0():
    var completeTemplateViewBytes = J.s_getBytes_0(get_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var bais = ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(completeTemplateViewBytes)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("Template: ") + J.jstrs(J.d_toString_0(J.jnewstring(completeTemplateViewBytes)))), self, "createInputStream()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bais

