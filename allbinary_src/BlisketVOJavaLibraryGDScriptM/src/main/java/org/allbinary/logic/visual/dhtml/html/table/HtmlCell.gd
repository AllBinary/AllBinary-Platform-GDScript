# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.table
class_name HtmlCell
extends HtmlTag

const jinterfaces_HtmlCell = " "
const jclassname_HtmlCell = "org.allbinary.logic.visual.dhtml.html.table.HtmlCell"
var END = ">"
var START = "<td "
var ENDTAG = "</td>"
var HEIGHT = "height"
var WIDTH = "width"
var height = null
var width = null
var before = null
var body = null
var after = null

func jfields_HtmlCell():
    return self

func jinit_HtmlCell_4(before, width, height, after):
    super.jinit_HtmlTag_0()
    self.jfields_HtmlCell()
    self.before = J.jnewstring(before)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.after = J.jnewstring(after)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.height = J.jnewstring(height)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.width = J.jnewstring(width)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    addAttribute_2(self.HEIGHT, self.height)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    addAttribute_2(self.WIDTH, self.width)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addText_1(body):
    self.body = body

func toString_0():
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var result = stringUtil.EMPTY_STRING
    var attributeKeys = self.otherAttributes.keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var attributeSize = J.jlen(attributeKeys)
    result = self.before
    result = (J.jstrs(result) + J.jstr(self.START))
    result = (J.jstrs(result) + J.jstr(" "))
    if true:
        var i = 0
        while (i < attributeSize):
            var key = attributeKeys[i]
            var value = self.otherAttributes.get_1(key)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if ((value != null) and (J.s_compareTo_1(value, stringUtil.EMPTY_STRING) != 0)):
                result = (J.jstrs(result) + J.jstr(key))
                result = (J.jstrs(result) + J.jstr("=\""))
                result = (J.jstrs(result) + J.jstr(value))
                result = (J.jstrs(result) + J.jstr("\" "))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    result = (J.jstrs(result) + J.jstr(self.END))
    result = (J.jstrs(result) + J.jstr(self.body))
    result = (J.jstrs(result) + J.jstr(self.ENDTAG))
    result = (J.jstrs(result) + J.jstr(self.after))
    return result

