# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.table
class_name HtmlTable
extends HtmlTag

const jinterfaces_HtmlTable = " "
const jclassname_HtmlTable = "org.allbinary.logic.visual.dhtml.html.table.HtmlTable"
var END = ">"
var START = "<table "
var ENDTAG = "</table>"
var CLASS = "class"
var DIRECTION = "dir"
var ID = "id"
var LANG = "lang"
var UNITS = "units"
var BORDER = "border"
var CELLPADDING = "cellpadding"
var CELLSPACING = "cellspacing"
var COLS = "cols"
var FLOAT = "float"
var FRAME = "frame"
var RULES = "rules"
var STYLE = "style"
var BORDERCOLLAPSE = "border-collapse: collapse"
var numberOfColumns = 0
var before = null
var border = null
var cellpadding = null
var cellspacing = null
var style = null
var name = null
var after = null
var htmlRowsVector = null

func jfields_HtmlTable():
    return self

func jinit_HtmlTable_4(before, cellpadding, cellspacing, after):
    super.jinit_HtmlTag_0()
    self.jfields_HtmlTable()
    self.before = before
    self.cellpadding = cellpadding
    self.cellspacing = cellspacing
    self.after = after
    self.htmlRowsVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    addAttribute_2(self.BORDER, CommonPhoneStrings.getInstance_0().ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    addAttribute_2(self.CELLPADDING, self.cellpadding)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    addAttribute_2(self.CELLSPACING, self.cellspacing)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    addAttribute_2(self.STYLE, self.BORDERCOLLAPSE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addRow_1(htmlRow):
    if (self.numberOfColumns < htmlRow.getNumberOfColumns_0()):
        self.numberOfColumns = htmlRow.getNumberOfColumns_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.htmlRowsVector.add_1(htmlRow)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_0():
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var result = stringUtil.EMPTY_STRING
    var attributeKeys = self.otherAttributes.keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    result = self.before
    result = (J.jstrs(result) + J.jstr(self.START))
    result = (J.jstrs(result) + J.jstr(" "))
    if true:
        var i = 0
        while (i < J.jlen(attributeKeys)):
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
    var size = self.htmlRowsVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var i = 0
        while (i < size):
            result = (J.jstrs(result) + J.jstr(J.d_toString_0(self.htmlRowsVector.get_1(i))))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            result = (J.jstrs(result) + J.jstr(" "))
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    result = (J.jstrs(result) + J.jstr(self.ENDTAG))
    result = (J.jstrs(result) + J.jstr(self.after))
    return result

