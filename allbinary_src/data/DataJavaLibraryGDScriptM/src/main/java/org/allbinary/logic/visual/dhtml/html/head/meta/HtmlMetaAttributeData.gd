# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.head.meta
class_name HtmlMetaAttributeData
extends JObject

const jinterfaces_HtmlMetaAttributeData = " "
const jclassname_HtmlMetaAttributeData = "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeData"
var id = 0
var name = null

func jfields_HtmlMetaAttributeData():
    return self

func jinit_HtmlMetaAttributeData_2(id, value):
    super.jinit_JObject_0()
    self.jfields_HtmlMetaAttributeData()
    self.name = value
    self.id = id
    return self

func equals_1(htmlMetaAttributeData):
    if (htmlMetaAttributeData.id == self.id):
        return true
    else:
        return false

func toString_0():
    return self.name

