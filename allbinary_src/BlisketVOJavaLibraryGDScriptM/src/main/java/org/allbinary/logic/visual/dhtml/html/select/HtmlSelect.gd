# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.select
class_name HtmlSelect
extends HtmlTag

const jinterfaces_HtmlSelect = " "
const jclassname_HtmlSelect = "org.allbinary.logic.visual.dhtml.html.select.HtmlSelect"
var END = ">"
var STARTSELECT = "<SELECT "
var ENDSELECT = "</SELECT>"
var SIZE = "SIZE=\""
var NAME = "NAME=\""
var STARTOPTION = "<OPTION"
var SELETED = "SELECTED"
var ENDOPTION = "</OPTION>"
var before = null
var name = null
var after = null
var size = null
var selected = null
var options = null
var multiple = "multiple"
var isMultipleSelect = false

func jfields_HtmlSelect():
    return self

func jinit_HtmlSelect_4(before, size, name, after):
    super.jinit_HtmlTag_0()
    self.jfields_HtmlSelect()
    self.before = before
    self.size = size
    self.name = name
    self.after = after
    self.options = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addOption_1(key):
    self.options.add_1(key)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addOptions_1(fileName):
    while true:
        var lineReader = LineReader.new().jinit_LineReader_1(fileName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        while lineReader.hasNext_0():
            var option = lineReader.next_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            addOption_1(option)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        addOption_1("Error")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setSelected_1(selected):
    self.selected = selected

func isMultiple_0():
    return self.isMultipleSelect

func setMultiple_1(value):
    self.isMultipleSelect = value

func getOptions_0():
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var result = stringUtil.EMPTY_STRING
    var optionsArray = self.options.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var optionsSize = J.jlen(optionsArray)
    if true:
        var i = 0
        while (i < optionsSize):
            var value = optionsArray[i]
            if ((value != null) and (J.s_compareTo_1(value, stringUtil.EMPTY_STRING) != 0)):
                result = (J.jstrs(result) + J.jstr(self.STARTOPTION))
                result = (J.jstrs(result) + J.jstr(self.END))
                result = (J.jstrs(result) + J.jstr(value))
                result = (J.jstrs(result) + J.jstr(self.ENDOPTION))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return result

func toString_0():
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var result = stringUtil.EMPTY_STRING
    var attributeKeys = self.otherAttributes.keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var attributeSize = J.jlen(attributeKeys)
    result = self.before
    result = (J.jstrs(result) + J.jstr(self.STARTSELECT))
    result = (J.jstrs(result) + J.jstr(self.NAME))
    result = (J.jstrs(result) + J.jstr(self.name))
    result = (J.jstrs(result) + J.jstr("\" "))
    result = (J.jstrs(result) + J.jstr(self.SIZE))
    result = (J.jstrs(result) + J.jstr(self.size))
    result = (J.jstrs(result) + J.jstr("\" "))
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
    if isMultiple_0():
        result = (J.jstrs(result) + J.jstr((J.jstrs((J.jstrs(" ") + J.jstrs(self.multiple))) + J.jstrs(" "))))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    result = (J.jstrs(result) + J.jstr(self.END))
    result = (J.jstrs(result) + J.jstr(getOptions_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    result = (J.jstrs(result) + J.jstr(self.ENDSELECT))
    result = (J.jstrs(result) + J.jstr(self.after))
    return result

