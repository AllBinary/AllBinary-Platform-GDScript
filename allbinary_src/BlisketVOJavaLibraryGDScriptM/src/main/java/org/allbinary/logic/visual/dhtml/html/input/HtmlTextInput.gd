# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
class_name HtmlTextInput
extends HtmlLengthInput

const jinterfaces_HtmlTextInput = " "
const jclassname_HtmlTextInput = "org.allbinary.logic.visual.dhtml.html.input.HtmlTextInput"

func jfields_HtmlTextInput():
    return self

func jinit_HtmlTextInput_4(before, name, value, after):
    super.jinit_HtmlLengthInput_5(before, HtmlInputData.getInstance_0().TEXT, name, value, after)
    self.jfields_HtmlTextInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setSize_1(19)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setMaxLength_1(60)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

