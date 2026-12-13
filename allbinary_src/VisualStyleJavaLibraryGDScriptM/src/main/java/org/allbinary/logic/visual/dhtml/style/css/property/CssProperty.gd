# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property
class_name CssProperty
extends JObject

const jinterfaces_CssProperty = " DomNodeInterface "
const jclassname_CssProperty = "org.allbinary.logic.visual.dhtml.style.css.property.CssProperty"
var logUtil = null
var propertyName = null
var cssPropertyValues = null

func jfields_CssProperty():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CssProperty_1_String(name):
    super.jinit_JObject_0()
    self.jfields_CssProperty()
    self.propertyName = name
    self.cssPropertyValues = CssPropertyValues.new().jinit_CssPropertyValues_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CssProperty_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_CssProperty()
    var propertyNode = DomSearchHelper.getNode_2(DomData.jget_VALUE(), node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.propertyName = DomNodeHelper.getTextNodeValue_1(propertyNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().STYLE):
        self.logUtil.putF_3((J.jstrs("Name: ") + J.jstrs(getName_0())), self, "CssProperty()")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var propertyValuesNode = DomSearchHelper.getNode_2(CssPropertyData.getInstance_0().VALUES, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.cssPropertyValues = CssPropertyValues.new().jinit_CssPropertyValues_1(propertyValuesNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return self.propertyName

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(CssPropertyData.getInstance_0().NAME, self.propertyName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var hashMap = toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("CssView HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "toXmlNode()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNameValueNodes_3(document, CssPropertyData.getInstance_0().NAME, self.propertyName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(self.cssPropertyValues.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

