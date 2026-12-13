# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
class_name HtmlRadioInput
extends HtmlValueInput

const jinterfaces_HtmlRadioInput = " "
const jclassname_HtmlRadioInput = "org.allbinary.logic.visual.dhtml.html.input.HtmlRadioInput"
var CHECKED = "checked"

func jfields_HtmlRadioInput():
    return self

func jinit_HtmlRadioInput_4(before, name, value, after):
    super.jinit_HtmlValueInput_5(before, HtmlInputData.getInstance_0().RADIO, name, value, after)
    self.jfields_HtmlRadioInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setSelected_0():
    super.addAttribute_2(self.CHECKED, BooleanFactory.getInstance_0().TRUE_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return

