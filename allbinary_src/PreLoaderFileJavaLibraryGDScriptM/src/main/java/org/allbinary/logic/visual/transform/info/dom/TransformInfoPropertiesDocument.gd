# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.dom
class_name TransformInfoPropertiesDocument
extends JObject

const jinterfaces_TransformInfoPropertiesDocument = " "
const jclassname_TransformInfoPropertiesDocument = "org.allbinary.logic.visual.transform.info.dom.TransformInfoPropertiesDocument"
var logUtil = null
var document = null

func jfields_TransformInfoPropertiesDocument():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TransformInfoPropertiesDocument_1(filePath):
    super.jinit_JObject_0()
    self.jfields_TransformInfoPropertiesDocument()
    var xmlFile = AbFile.createAbFile_1(filePath)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.document = DomDocumentFileHelper.createDocument_1(xmlFile)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toTransformInfoPropertiesHashMap_0():
    while true:
        var transformInfoPropertiesHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformInfosNode = self.document.getElementsByTagName_1(TransformInfosData.getInstance_0().NAME).item_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformInfosChildNodeList = transformInfosNode.getChildNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformInfoNodeVector = DomSearchHelper.getAllNodes_2(TransformInfoData.getInstance_0().NAME, transformInfosChildNodeList)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Size: ") + J.jstr(transformInfoNodeVector.size_0())), self, "toTransformInfoPropertiesHashMap()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = transformInfoNodeVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var node = null
        var transformInfoProperties = null
        if true:
            var index = 0
            while (index < size):
                node = transformInfoNodeVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                transformInfoProperties = TransformInfoPropertiesFactory.getInstance_0().getInstance_1(node)
                if JThrowable.any_pending and JThrowable.pending != null: break
                transformInfoPropertiesHashMap.put_2(transformInfoProperties.getName_0(), transformInfoProperties)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return transformInfoPropertiesHashMap
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "toTransformInfoPropertiesHashMap()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

