# Generated Code Do Not Modify
# package org.allbinary.logic.visual.theme
class_name ThemePropertiesView
extends JObject

const jinterfaces_ThemePropertiesView = " DomNodeInterface "
const jclassname_ThemePropertiesView = "org.allbinary.logic.visual.theme.ThemePropertiesView"
var themeInterface = null

func jfields_ThemePropertiesView():
    return self

func jinit_ThemePropertiesView_1(themeInterface):
    super.jinit_JObject_0()
    self.jfields_ThemePropertiesView()
    self.themeInterface = themeInterface
    return self

func toXmlNode_1(document):
    var node = ModDomHelper.createNameValueNodes_3(document, ThemeData.getInstance_0().NAME, self.themeInterface.toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

