# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.style.css.property
class_name CssPropertyView
extends JObject

const jinterfaces_CssPropertyView = " DomNodeInterface "
const jclassname_CssPropertyView = "org.allbinary.logic.visual.dhtml.style.css.property.CssPropertyView"
var commonStrings = null
var cssProperty = null

func jfields_CssPropertyView():
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_CssPropertyView_1_String(name):
    super.jinit_JObject_0()
    self.jfields_CssPropertyView()
    self.cssProperty = CssProperty.new().jinit_CssProperty_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CssPropertyView_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_CssPropertyView()
    self.cssProperty = CssProperty.new().jinit_CssProperty_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_CssPropertyView_1_CssProperty(cssProperty):
    super.jinit_JObject_0()
    self.jfields_CssPropertyView()
    self.cssProperty = cssProperty
    return self

func getProperty_0():
    return self.cssProperty

func toXmlNode_1(document):
    return self.cssProperty.toXmlNode_1(document)

