# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
class_name NameSpaceRequestParams
extends RequestParams

const jinterfaces_NameSpaceRequestParams = " "
const jclassname_NameSpaceRequestParams = "org.allbinary.logic.communication.http.request.NameSpaceRequestParams"
var logUtil = null

func jfields_NameSpaceRequestParams():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_NameSpaceRequestParams_0():
    super.jinit_RequestParams_0()
    self.jfields_NameSpaceRequestParams()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3("Constructing empty", self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_NameSpaceRequestParams_1_HttpServletRequest(httpServletRequest):
    super.jinit_RequestParams_1(httpServletRequest)
    self.jfields_NameSpaceRequestParams()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3("Constructing from HttpServletRequest", self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_NameSpaceRequestParams_1_PageContext(pageContext):
    super.jinit_RequestParams_1(pageContext)
    self.jfields_NameSpaceRequestParams()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3("Constructing from PageContext", self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func createPackageNode_3(document, packageName, packagePropertiesHashMap):
    var node = document.createElement_1(packageName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var propertyKeySet = packagePropertiesHashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var propertyKeySetArray = propertyKeySet.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(propertyKeySetArray)
    if true:
        var index = 0
        while (index < size):
            var propertyName = propertyKeySetArray[index]
            var propertyValue = packagePropertiesHashMap.get_1(propertyName)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var propertyNode = ModDomHelper.createTextNode_3(document, propertyName, propertyValue)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(propertyNode)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func createPackageMultiNode_4(document, nameSpaceRequestParam, packageName, packagePropertiesHashMap):
    var beginIndex = J.s_indexOf_1(packageName, 91)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var indexValue = J.s_substring_2(packageName, (((int(beginIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(J.s_length_0(packageName) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var multiElementPackage = J.s_substring_2(packageName, 0, beginIndex)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var selectedValue = nameSpaceRequestParam.getValue_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var propertyValue = packagePropertiesHashMap.get_1(DomData.jget_VALUE())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (J.s_compareTo_1(propertyValue, NameSpaceRequestParamData.VALUE) != 0):
        selectedValue = propertyValue
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs("\nAppending Multinode Element: ") + J.jstrs(multiElementPackage))) + J.jstrs("["))) + J.jstrs(indexValue))) + J.jstrs("] "))) + J.jstrs(selectedValue)), self, "createPackageMultiNode")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nextNode = ModDomHelper.createNameValueNodes_3(document, multiElementPackage, selectedValue)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var indexNode = ModDomHelper.createTextNode_3(document, DomData.jget_INDEX(), indexValue)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    nextNode.appendChild_1(indexNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return nextNode

func getRootNode_3(rootElementPackage, packagePropertiesHashMap, document):
    var rootNode = DomSearchHelper.getNodeNoThrow_2(rootElementPackage, document.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (rootNode == null):
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
            self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs((J.jstrs("\nAppending Document Root: ") + J.jstrs("\nElementName: "))) + J.jstrs(rootElementPackage))) + J.jstrs("\nProperties: "))) + J.jstrs(J.d_toString_0(packagePropertiesHashMap))), self, "getRootNode")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var node = createPackageNode_3(document, rootElementPackage, packagePropertiesHashMap)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        document.appendChild_1(node)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
            self.logUtil.putF_3((J.jstrs("\nAppended Document Created: ") + J.jstrs(XmlDocumentHelper.toString_1(document))), self, "getRootNode")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return node
    else:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
            self.logUtil.putF_3("\nUsing Existing Root Node", self, "getRootNode")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return rootNode
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addNewProperties_3(document, node, nextPackagePropertiesHashMap):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("\nAdding Any New Properties: ").append_1(J.d_toString_0(nextPackagePropertiesHashMap)).append_1("\nto node: ").append_1(node.getNodeName_0())), self, "addNewProperties")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var propertyNameSet = nextPackagePropertiesHashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var propertyNameSetArray = propertyNameSet.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(propertyNameSetArray)
    if true:
        var index = 0
        while (index < size):
            var nextPropertyName = propertyNameSetArray[index]
            var propertyValue = StringUtil.getInstance_0().getNonNull_1(nextPackagePropertiesHashMap.get_1(nextPropertyName))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var valueNode = DomSearchHelper.getNodeNoThrow_2(nextPropertyName, node.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (valueNode != null):
                var existingElementNodeTextNodeValue = DomNodeHelper.getTextNodeValue_1(valueNode)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs("\nIf property: \"") + J.jstrs(nextPropertyName))) + J.jstrs(" is the same as:\n"))) + J.jstrs("Node: "))) + J.jstr(node.getNodeName_0()))) + J.jstrs(" then: "))) + J.jstrs(propertyValue))) + J.jstrs("=="))) + J.jstrs(existingElementNodeTextNodeValue)), self, "addNewProperties")
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if (J.s_compareTo_1(propertyValue, existingElementNodeTextNodeValue) != 0):
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                        self.logUtil.putF_3("At least one Property from NameSpaceRequest Package was different from Node", self, "addNewProperties")
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    JThrowable.jraise(Exception.new().jinit_Exception_1("Property Modifications Should Not Occur"))
                    return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Adding a new Property: ") + J.jstrs(nextPropertyName))) + J.jstrs("="))) + J.jstrs(propertyValue)), self, "addNewProperties")
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var newPropertyNode = ModDomHelper.createTextNode_3(document, nextPropertyName, propertyValue)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                node.appendChild_1(newPropertyNode)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func isElementValueTextNodeEqual_2(nextPackagePropertiesHashMap, node):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("\nComparing the value property in: ") + J.jstrs(J.d_toString_0(nextPackagePropertiesHashMap)))) + J.jstrs("\nto node child leaves of node: "))) + J.jstr(node.getNodeName_0())), self, "isElementValueTextNodeEqual")
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var propertyValue = nextPackagePropertiesHashMap.get_1(DomData.jget_VALUE())
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var valueNode = DomSearchHelper.getNodeNoThrow_2(DomData.jget_VALUE(), node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (valueNode != null):
        var existingElementNodeTextNodeValue = DomNodeHelper.getTextNodeValue_1(valueNode)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (J.s_compareTo_1(propertyValue, existingElementNodeTextNodeValue) == 0):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                self.logUtil.putF_3("Value Node is the same", self, "isElementValueTextNodeEqual")
                if JThrowable.any_pending and JThrowable.pending != null: return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
    else:
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func isElementValueTextNodeUnique_2(nextPackagePropertiesHashMap, elementNodeVector):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3((J.jstrs((J.jstrs("\nComparing Properties of: ") + J.jstr(elementNodeVector.size_0()))) + J.jstrs(" Nodes")), self, "isElementValueTextNodeUnique")
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var size = elementNodeVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if true:
        var index = 0
        while (index < size):
            var existingElementNode = elementNodeVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            if isElementValueTextNodeEqual_2(nextPackagePropertiesHashMap, existingElementNode):
                return index
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func addChildren_3(document, rootNode, nameSpaceRequestParam):
    var node = rootNode
    var packageVector = nameSpaceRequestParam.getPackages_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = packageVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 1
        while (index < size):
            var nextPackageName = packageVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("\nTrying to Add Child to Node: ").append_1(node.getNodeName_0()).append_1("\nwith new PackageName: ").append_1(nextPackageName)), self, "addChildren")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var nextPackagePropertiesHashMap = nameSpaceRequestParam.getPackageProperties_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var elementNodeVector = DomSearchHelper.getAllNodesNoThrow_2(nextPackageName, node.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                self.logUtil.putF_3((J.jstrs((J.jstrs("\nDocument Contains ") + J.jstr(elementNodeVector.size_0()))) + J.jstrs(" Node(s) With Same Name")), self, "addChildren")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var isElementValueTextNodeUniqueIndex = isElementValueTextNodeUnique_2(nextPackagePropertiesHashMap, elementNodeVector)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if ((((elementNodeVector.size_0() == 0) or (isElementValueTextNodeUniqueIndex == (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) and (not J.s_endsWith_1(nextPackageName, CommonSeps.getInstance_0().BRACKET_CLOSE))):
                var nextNode = createPackageNode_3(document, nextPackageName, nextPackagePropertiesHashMap)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                node.appendChild_1(nextNode)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                node = nextNode
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                    self.logUtil.putF_3((J.jstrs("\nAppended Package: ") + J.jstr(node.getNodeName_0())), self, "addChildren")
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    self.logUtil.putF_3((J.jstrs("\nAppended Document Created: ") + J.jstrs(XmlDocumentHelper.toString_1(document))), self, "addChildren")
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            elif J.s_endsWith_1(nextPackageName, CommonSeps.getInstance_0().BRACKET_CLOSE):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                    self.logUtil.putF_3("Package is MultiNode: just append", self, "addChildren")
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var nextNode = createPackageMultiNode_4(document, nameSpaceRequestParam, nextPackageName, nextPackagePropertiesHashMap)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                node.appendChild_1(nextNode)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                node = nextNode
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                    self.logUtil.putF_3((J.jstrs("\nAppended Multinode Element: ") + J.jstrs(XmlDocumentHelper.toString_1(document))), self, "addChildren")
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            else:
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                    self.logUtil.putF_3("Value Node already exists: Now compare (properties to leaf nodes)", self, "addChildren")
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var nodeNameDuplicateNode = elementNodeVector.get_1(isElementValueTextNodeUniqueIndex)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                node = addNewProperties_3(document, nodeNameDuplicateNode, nextPackagePropertiesHashMap)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                    self.logUtil.putF_3("\nDuplicate Node Found: Moving to next child ^", self, "addChildre")
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return document

func addNameSpace_3(key, value, document):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("NameSpace key: ").append_1(key).append_1(" Value: ").append_1(value)), self, "addNameSpace")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nameSpaceRequestParam = NameSpaceRequestParam.new().jinit_NameSpaceRequestParam_2(key, value)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var packageVector = nameSpaceRequestParam.getPackages_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = packageVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var packageName = packageVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var packagePropertiesHashMap = nameSpaceRequestParam.getPackageProperties_1(packageVector.indexOf_1(packageName))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var rootNode = getRootNode_3(packageName, packagePropertiesHashMap, document)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (index < (((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                return addChildren_3(document, rootNode, nameSpaceRequestParam)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return document

func toHashMap_0():
    var document = DomDocumentHelper.create_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keys = getMap_0().keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keyArray = keys.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keySize = J.jlen(keyArray)
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3((J.jstrs("NameSpace Request Size: ") + J.jstr(keys.size_0())), self, "toHashMap")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < keySize):
            var key = keyArray[i]
            var anyType = getMap_0().get_1(key)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var className = J.d_getClass_0(anyType).getName_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                self.logUtil.putF_3((J.jstrs("Request Param Class: ") + J.jstrs(className)), self, "toHashMap")
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (getMap_0().get_1(key) is String):
                var value = getMap_0().get_1(key)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if (J.s_indexOf_1(key, NameSpaceRequestParamData.NAME) < 0):
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                        self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Not NameSpace key: ") + J.jstrs(key))) + J.jstrs(" Value: "))) + J.jstrs(value)), self, "toHashMap()")
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    hashMap.put_2(J.jnewstring(key), J.jnewstring(value))
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                else:
                    document = addNameSpace_3(J.jnewstring(key), J.jnewstring(value), document)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            elif J.jinstanceof(getMap_0().get_1(key), ""):
                var values = getMap_0().get_1(key)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if (J.s_indexOf_1(key, NameSpaceRequestParamData.NAME) < 0):
                    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
                        self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Not NameSpace key: ") + J.jstrs(key))) + J.jstrs(" Value: "))) + J.jstrs(values[0])), self, "toHashMap()")
                        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    hashMap.put_2(J.jnewstring(key), J.jnewstring(values[0]))
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                else:
                    document = addNameSpace_3(J.jnewstring(key), J.jnewstring(values[0]), document)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPREQUEST):
        self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs("NameSpaceRequestParams: ") + J.jstrs(J.d_toString_0(getMap_0())))) + J.jstrs("\ntoHashMap(): "))) + J.jstrs(J.d_toString_0(hashMap)))) + J.jstrs("\nDocument Created: "))) + J.jstrs(XmlDocumentHelper.toString_1(document))), self, "toHashMap()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(NameSpaceRequestParamData.DOCUMENT, document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

