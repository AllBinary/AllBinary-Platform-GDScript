# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.table
class_name HtmlRow
extends HtmlTag

const jinterfaces_HtmlRow = " "
const jclassname_HtmlRow = "org.allbinary.logic.visual.dhtml.html.table.HtmlRow"
var END = ">"
var START = "<tr "
var ENDTAG = "</tr>"
var numberOfColumns = 0
var before = null
var after = null
var htmlCellsVector = null

func jfields_HtmlRow():
    return self

func jinit_HtmlRow_2(before, after):
    super.jinit_HtmlTag_0()
    self.jfields_HtmlRow()
    self.before = J.jnewstring(before)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.after = J.jnewstring(after)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.htmlCellsVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addCell_1(htmlCell):
    self.htmlCellsVector.add_1(htmlCell)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.numberOfColumns = J.jint(self.numberOfColumns + 1)

func getNumberOfColumns_0():
    return self.numberOfColumns

func toString_0():
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var result = stringUtil.EMPTY_STRING
    var attributeKeys = self.otherAttributes.keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var attributeSize = J.jlen(attributeKeys)
    var cellSize = self.htmlCellsVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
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
    if true:
        var i = 0
        while (i < cellSize):
            result = (J.jstrs(result) + J.jstr(J.d_toString_0(self.htmlCellsVector.get_1(i))))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            result = (J.jstrs(result) + J.jstr(" "))
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    result = (J.jstrs(result) + J.jstr(self.ENDTAG))
    result = (J.jstrs(result) + J.jstr(self.after))
    return result

