# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html
class_name HtmlForm
extends JObject

const jinterfaces_HtmlForm = " "
const jclassname_HtmlForm = "org.allbinary.logic.visual.dhtml.html.HtmlForm"
var FORMBEGIN = "<form "
var END = ">"
var FORMEND = "</form>"
var ACTION = "ACTION=\""
var GET = "GET\""
var POST = "POST\""
var METHODS = null
var METHOD = "METHOD=\""
var method = null
var action = null
var inputs = null

func jfields_HtmlForm():
    self.METHODS = [self.GET, self.POST]
    return self

func jinit_HtmlForm_1(action):
    super.jinit_JObject_0()
    self.jfields_HtmlForm()
    self.action = action
    self.inputs = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setPost_0():
    self.method = self.POST

func setGet_0():
    self.method = self.GET

func addInput_1(htmlInput):
    self.inputs.add_1(htmlInput)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addTable_1(htmlTable):
    self.inputs.add_1(htmlTable)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_0():
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var result = stringUtil.EMPTY_STRING
    var inputArray = self.inputs.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var inputSize = J.jlen(inputArray)
    result = self.FORMBEGIN
    result = (J.jstrs(result) + J.jstr(self.METHOD))
    result = (J.jstrs(result) + J.jstr(self.method))
    result = (J.jstrs(result) + J.jstr("\" "))
    result = (J.jstrs(result) + J.jstr(self.ACTION))
    result = (J.jstrs(result) + J.jstr(self.action))
    result = (J.jstrs(result) + J.jstr("\" "))
    result = (J.jstrs(result) + J.jstr(self.END))
    if true:
        var i = 0
        while (i < inputSize):
            result = (J.jstrs(result) + J.jstr(J.d_toString_0(inputArray[i])))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            result = (J.jstrs(result) + J.jstr(" "))
            i = J.jint(i + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    result = (J.jstrs(result) + J.jstr(self.FORMEND))
    return result

