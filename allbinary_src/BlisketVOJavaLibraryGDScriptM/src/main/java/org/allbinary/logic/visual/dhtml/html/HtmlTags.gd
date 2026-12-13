# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html
class_name HtmlTags
extends JObject

const jinterfaces_HtmlTags = " "
const jclassname_HtmlTags = "org.allbinary.logic.visual.dhtml.html.HtmlTags"
var htmlTagVector = null

func jfields_HtmlTags():
    return self

func jinit_HtmlTags_0():
    super.jinit_JObject_0()
    self.jfields_HtmlTags()
    self.htmlTagVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func get_1(index):
    return self.htmlTagVector.get_1(index)

func add_1(htmlTag):
    self.htmlTagVector.add_1(htmlTag)
    if JThrowable.any_pending and JThrowable.pending != null: return

func size_0():
    return self.htmlTagVector.size_0()

