# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css
class_name CssElementView
extends JObject

const jinterfaces_CssElementView = " DomNodeInterface "
const jclassname_CssElementView = "org.allbinary.logic.visual.dhtml.style.css.CssElementView"
var logUtil = null
var commonStrings = null
var TITLE = "title"
var DESCRIPTION = "description"
var value = null
var title = null
var description = null
var cssElementVector = null
var cssPropertyVector = null

func jfields_CssElementView():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_CssElementView_0():
    super.jinit_JObject_0()
    self.jfields_CssElementView()
    self.cssPropertyVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.title = stringUtil.EMPTY_STRING
    self.description = stringUtil.EMPTY_STRING
    self.value = stringUtil.EMPTY_STRING
    return self

func jinit_CssElementView_1(node):
    super.jinit_JObject_0()
    self.jfields_CssElementView()
    while true:
        var valueNode = DomSearchHelper.getNode_2(DomData.jget_VALUE(), node.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.value = DomNodeHelper.getTextNodeValue_1(valueNode)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var titleValueNode = DomSearchHelper.getNodeNoThrow_2(self.TITLE, node.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (titleValueNode != null):
            self.title = DomNodeHelper.getTextNodeValue_1(titleValueNode)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            var stringUtil = StringUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.title = stringUtil.EMPTY_STRING
        if JThrowable.any_pending and JThrowable.pending != null: break
        var descriptionValueNode = DomSearchHelper.getNodeNoThrow_2(self.DESCRIPTION, node.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (descriptionValueNode != null):
            self.description = DomNodeHelper.getTextNodeValue_1(descriptionValueNode)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            self.description = StringUtil.getInstance_0().EMPTY_STRING
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Value: ").append_1(self.value).append_1("\nTitle: ").append_1(self.title).append_1("\nDescription: ").append_1(self.description)), self, self.commonStrings.CONSTRUCTOR)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var cssElementStyleNodeVector = DomSearchHelper.getAllNodes_2(CssElementData.getInstance_0().NAME, node.getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Child Css Elements: ") + J.jstr(cssElementStyleNodeVector.size_0())), self, "CssElementView()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.cssElementVector = CssElementsValidationFactory.getInstance_1(cssElementStyleNodeVector)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var nodeList = node.getChildNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.cssPropertyVector = CssPropertiesValidationFactory.getInstance_1(nodeList)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Value: ").append_1(self.value).append_1("\nTitle: ").append_1(self.title).append_1("\nDescription: ").append_1(self.description)), self, self.commonStrings.CONSTRUCTOR, e)
            if JThrowable.any_pending and JThrowable.pending != null: return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        JThrowable.jraise(Exception.new().jinit_Exception_1("CssElementView"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getValue_0():
    return self.value

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(DomData.jget_VALUE(), self.value)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.TITLE, self.title)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.DESCRIPTION, self.description)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var hashMap = toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("CssView HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "toXmlNode")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNodeWithValueNodes_3(document, CssElementData.getInstance_0().NAME, hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.cssPropertyVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var cssPropertyDomNodeInterface = self.cssPropertyVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(cssPropertyDomNodeInterface.toXmlNode_1(document))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size2 = self.cssElementVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size2):
            var cssElementDomNodeInterface = self.cssElementVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(cssElementDomNodeInterface.toXmlNode_1(document))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

