# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html
class_name HtmlTag
extends JObject

const jinterfaces_HtmlTag = " "
const jclassname_HtmlTag = "org.allbinary.logic.visual.dhtml.html.HtmlTag"
var otherAttributes = null

func jfields_HtmlTag():
    return self

func jinit_HtmlTag_0():
    super.jinit_JObject_0()
    self.jfields_HtmlTag()
    self.otherAttributes = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addAttribute_2(key, value):
    self.otherAttributes.put_2(key, value)
    if JThrowable.any_pending and JThrowable.pending != null: return

