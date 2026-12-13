# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property
class_name CssPropertiesValidationFactory
extends JObject

const jinterfaces_CssPropertiesValidationFactory = " "
const jclassname_CssPropertiesValidationFactory = "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertiesValidationFactory"

func jfields_CssPropertiesValidationFactory():
    return self

func jinit_CssPropertiesValidationFactory_0():
    super.jinit_JObject_0()
    self.jfields_CssPropertiesValidationFactory()
    pass
    return self

static func getInstance_1_NodeList(nodeList):
    var propertiesVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < nodeList.getLength_0()):
            var node = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (J.d_compareTo_1(node.getNodeName_0(), CssPropertyData.getInstance_0().NAME) == 0):
                var cssPropertyValidationInterface = CssPropertyValidationFactory.getInstance_1(node)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                propertiesVector.add_1(cssPropertyValidationInterface)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return propertiesVector

static func getInstance_1_HashMap(hashMap):
    var styles = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return styles

