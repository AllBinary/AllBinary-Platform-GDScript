# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
class_name HtmlInput
extends HtmlTag

const jinterfaces_HtmlInput = " "
const jclassname_HtmlInput = "org.allbinary.logic.visual.dhtml.html.input.HtmlInput"
var END = ">"
var STARTINPUT = "<INPUT "
var ENDINPUT = "</INPUT>"
var TYPE = "TYPE=\""
var NAME = "NAME=\""
var before = null
var type = null
var name = null
var after = null

func jfields_HtmlInput():
    return self

func jinit_HtmlInput_4(before, type, name, after):
    super.jinit_HtmlTag_0()
    self.jfields_HtmlInput()
    self.before = before
    self.type = type
    self.name = name
    self.after = after
    return self

func toString_0():
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var result = stringUtil.EMPTY_STRING
    var attributeKeys = self.otherAttributes.keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var attributeSize = J.jlen(attributeKeys)
    result = self.before
    result = (J.jstrs(result) + J.jstr(self.STARTINPUT))
    result = (J.jstrs(result) + J.jstr(self.TYPE))
    result = (J.jstrs(result) + J.jstr(self.type))
    result = (J.jstrs(result) + J.jstr("\" "))
    result = (J.jstrs(result) + J.jstr(self.NAME))
    result = (J.jstrs(result) + J.jstr(self.name))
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
    result = (J.jstrs(result) + J.jstr(self.END))
    result = (J.jstrs(result) + J.jstr(self.ENDINPUT))
    result = (J.jstrs(result) + J.jstr(self.after))
    return result

