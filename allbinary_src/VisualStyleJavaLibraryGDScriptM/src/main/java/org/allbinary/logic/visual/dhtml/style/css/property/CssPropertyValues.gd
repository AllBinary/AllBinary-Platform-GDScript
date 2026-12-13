# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property
class_name CssPropertyValues
extends JObject

const jinterfaces_CssPropertyValues = " DomNodeInterface "
const jclassname_CssPropertyValues = "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyValues"
var logUtil = null
var propertyValueVector = null

func jfields_CssPropertyValues():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CssPropertyValues_0():
    super.jinit_JObject_0()
    self.jfields_CssPropertyValues()
    self.propertyValueVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CssPropertyValues_1(node):
    super.jinit_JObject_0()
    self.jfields_CssPropertyValues()
    var indexPropertyValueHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.propertyValueVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var cssPropertyNodeVector = DomSearchHelper.getAllNodes_2(CssPropertyValueData.getInstance_0().NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().STYLE):
        self.logUtil.putF_3((J.jstrs("Number Of Properties: ") + J.jstr(cssPropertyNodeVector.size_0())), self, "CssProperties()")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = cssPropertyNodeVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            var cssPropertyValueNode = cssPropertyNodeVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var valueNode = DomSearchHelper.getNode_2(DomData.jget_VALUE(), cssPropertyValueNode.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var propertyValue = DomNodeHelper.getTextNodeValue_1(valueNode)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().STYLE):
                self.logUtil.putF_3((J.jstrs("Property Value: ") + J.jstrs(propertyValue)), self, "CssProperties()")
                if JThrowable.any_pending and JThrowable.pending != null: return self
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var indexNode = DomSearchHelper.getNode_2(DomData.jget_INDEX(), cssPropertyValueNode.getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var indexValue = DomNodeHelper.getTextNodeValue_1(indexNode)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            indexPropertyValueHashMap.put_2(indexValue, propertyValue)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size2 = indexPropertyValueHashMap.keySet_0().size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size2):
            var indexInt = index
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var propertyValue = indexPropertyValueHashMap.get_1(J.d_toString_0(indexInt))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.propertyValueVector.add_1(propertyValue)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toHashMap_0():
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var cssPropertyValueData = CssPropertyValueData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.propertyValueVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var value = self.propertyValueVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(cssPropertyValueData.NAME)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(commonSeps.BRACKET_OPEN)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.appendint_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(commonSeps.BRACKET_CLOSE)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            hashMap.put_2(J.d_toString_0(stringBuffer), value)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var hashMap = toHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.putF_3((J.jstrs("CssPropertyValues HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "toXmlNode()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return ModDomHelper.createNameValueIndexNodes_4(document, CssPropertyData.getInstance_0().VALUES, CssPropertyValueData.getInstance_0().NAME, self.propertyValueVector)

