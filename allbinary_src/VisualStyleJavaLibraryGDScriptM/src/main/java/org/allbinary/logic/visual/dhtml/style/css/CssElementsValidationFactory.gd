# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css
class_name CssElementsValidationFactory
extends JObject

const jinterfaces_CssElementsValidationFactory = " "
const jclassname_CssElementsValidationFactory = "org.allbinary.logic.visual.dhtml.style.css.CssElementsValidationFactory"

func jfields_CssElementsValidationFactory():
    return self

func jinit_CssElementsValidationFactory_0():
    super.jinit_JObject_0()
    self.jfields_CssElementsValidationFactory()
    pass
    return self

static func getInstance_1_BasicArrayList(cssElementStyleNodeList):
    var styles = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = cssElementStyleNodeList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var cssElementStyleNode = null
    var cssValidationInterface = null
    if true:
        var index = 0
        while (index < size):
            cssElementStyleNode = cssElementStyleNodeList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            cssValidationInterface = CssElementValidationFactory.getInstance_1(cssElementStyleNode)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            styles.add_1(cssValidationInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return styles

static func getInstance_1_HashMap(hashMap):
    var styles = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return styles

