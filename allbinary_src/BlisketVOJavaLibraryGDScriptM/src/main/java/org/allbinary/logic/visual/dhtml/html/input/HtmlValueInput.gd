# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
class_name HtmlValueInput
extends HtmlInput

const jinterfaces_HtmlValueInput = " "
const jclassname_HtmlValueInput = "org.allbinary.logic.visual.dhtml.html.input.HtmlValueInput"
var value = null
var VALUE = "VALUE"

func jfields_HtmlValueInput():
    return self

func jinit_HtmlValueInput_5(before, type, name, value, after):
    super.jinit_HtmlInput_4(before, type, name, after)
    self.jfields_HtmlValueInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.value = stringUtil.EMPTY_STRING
    addAttribute_2(self.VALUE, value)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

