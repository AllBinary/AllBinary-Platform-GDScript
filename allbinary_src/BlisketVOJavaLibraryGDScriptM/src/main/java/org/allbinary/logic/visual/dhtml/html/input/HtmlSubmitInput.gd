# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
class_name HtmlSubmitInput
extends HtmlValueInput

const jinterfaces_HtmlSubmitInput = " "
const jclassname_HtmlSubmitInput = "org.allbinary.logic.visual.dhtml.html.input.HtmlSubmitInput"

func jfields_HtmlSubmitInput():
    return self

func jinit_HtmlSubmitInput_4(before, name, value, after):
    super.jinit_HtmlValueInput_5(before, HtmlInputData.getInstance_0().SUBMIT, name, value, after)
    self.jfields_HtmlSubmitInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

