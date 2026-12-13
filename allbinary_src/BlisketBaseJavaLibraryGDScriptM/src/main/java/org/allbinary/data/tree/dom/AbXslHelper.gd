# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name AbXslHelper
extends JObject

const jinterfaces_AbXslHelper = " "
const jclassname_AbXslHelper = "org.allbinary.data.tree.dom.AbXslHelper"
static var instance = null
static func jget_instance():
    jclinit_AbXslHelper()
    return instance
static func jset_instance(value):
    jclinit_AbXslHelper()
    instance = value
    return value

static var jclinitstate_AbXslHelper = false
static func jclinit_AbXslHelper():
    if jclinitstate_AbXslHelper:
        return
    jclinitstate_AbXslHelper = true
    instance = AbXslHelper.new().jinit_AbXslHelper_0()

func jfields_AbXslHelper():
    return self

func jinit_AbXslHelper_0():
    jclinit_AbXslHelper()
    super.jinit_JObject_0()
    self.jfields_AbXslHelper()
    return self

static func getInstance_0():
    jclinit_AbXslHelper()
    return AbXslHelper.instance

func translate_2_AbFile_AbFile(xslFile, xmlFile):
    return translate_2_String_String(xslFile.getAbsolutePath_0(), xmlFile.getAbsolutePath_0())

func translate_2_AbPath_AbPath(xslPath, xmlPath):
    return translate_2_String_String(xslPath.getPath_0(), xmlPath.getPath_0())

func translate_2_String_String(xsltFilePath, xmlFilePath):
    while true:
        var outputStream = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67304 = J.d_toString_0(XslHelper.getInstance_0().translate_3(StreamSource.new().jinit_StreamSource_1(xsltFilePath), StreamSource.new().jinit_StreamSource_1(xmlFilePath), StreamResult.new().jinit_StreamResult_1(outputStream)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67304
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

