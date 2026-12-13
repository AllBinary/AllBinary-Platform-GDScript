# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
class_name HtmlPasswordInput
extends HtmlLengthInput

const jinterfaces_HtmlPasswordInput = " "
const jclassname_HtmlPasswordInput = "org.allbinary.logic.visual.dhtml.html.input.HtmlPasswordInput"

func jfields_HtmlPasswordInput():
    return self

func jinit_HtmlPasswordInput_4(before, name, value, after):
    super.jinit_HtmlLengthInput_5(before, HtmlInputData.getInstance_0().PASSWORD, name, value, after)
    self.jfields_HtmlPasswordInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setSize_1(32)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setMaxLength_1(128)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

