# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name SimpleTransform
extends JObject

const jinterfaces_SimpleTransform = " "
const jclassname_SimpleTransform = "org.allbinary.data.tree.dom.SimpleTransform"
var xsltFilePath = null
var dataFilePath = null

func jfields_SimpleTransform():
    return self

func jinit_SimpleTransform_2(xsltFilePath, dataFilePath):
    super.jinit_JObject_0()
    self.jfields_SimpleTransform()
    self.xsltFilePath = xsltFilePath
    self.dataFilePath = dataFilePath
    return self

func transform_0():
    var inputStream = AbFileLocalInputStream.new().jinit_AbFileLocalInputStream_1(AbFile.createAbFileFromAbPath_1(self.xsltFilePath))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var document = DomDocumentHelper.create_1(AbFileLocalInputStream.new().jinit_AbFileLocalInputStream_1(AbFile.createAbFileFromAbPath_1(self.dataFilePath)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var result = XslHelper.getInstance_0().translate_2(StreamSource.new().jinit_StreamSource_1(inputStream), StreamSource.new().jinit_StreamSource_1(StringBufferInputStream.new().jinit_StringBufferInputStream_1(XmlDocumentHelper.toString_1(document))))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return result

