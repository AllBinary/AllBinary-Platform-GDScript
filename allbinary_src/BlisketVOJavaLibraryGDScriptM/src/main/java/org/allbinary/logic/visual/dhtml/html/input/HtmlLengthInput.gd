# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
class_name HtmlLengthInput
extends HtmlValueInput

const jinterfaces_HtmlLengthInput = " "
const jclassname_HtmlLengthInput = "org.allbinary.logic.visual.dhtml.html.input.HtmlLengthInput"
var MAXLENGTH = "MAXLENGTH"
var SIZE = "SIZE"
var length = null
var size = null

func jfields_HtmlLengthInput():
    return self

func jinit_HtmlLengthInput_5(before, type, name, value, after):
    super.jinit_HtmlValueInput_5(before, type, name, value, after)
    self.jfields_HtmlLengthInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setMaxLength_1(length):
    self.length = J.jnewstring(J.d_toString_0(length))
    if JThrowable.any_pending and JThrowable.pending != null: return
    addAttribute_2(self.MAXLENGTH, self.length)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setSize_1(size):
    self.size = J.jnewstring(J.d_toString_0(size))
    if JThrowable.any_pending and JThrowable.pending != null: return
    addAttribute_2(self.MAXLENGTH, self.size)
    if JThrowable.any_pending and JThrowable.pending != null: return

