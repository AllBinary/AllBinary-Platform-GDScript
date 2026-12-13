# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom.document
class_name DomDocumentFileHelper
extends JObject

const jinterfaces_DomDocumentFileHelper = " "
const jclassname_DomDocumentFileHelper = "org.allbinary.data.tree.dom.document.DomDocumentFileHelper"

func jfields_DomDocumentFileHelper():
    return self

func jinit_DomDocumentFileHelper_0():
    super.jinit_JObject_0()
    self.jfields_DomDocumentFileHelper()
    pass
    return self

static func createDocument_1(xmlFile):
    while true:
        var jreturnN67393 = DomDocumentHelper.create_1(AbFileInputStream.createFromAbFile_1(xmlFile))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67393
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func save_2(file, document):
    var dataOutputStream = null
    while true:
        var copyTransformerFactory = TransformerFactory.newInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var copyTransformer = copyTransformerFactory.newTransformer_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var domSource = DOMSource.new().jinit_DOMSource_1(document)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if file.isFile_0():
            file.delete_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        file.createNewFile_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream = DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(file)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var streamResult = StreamResult.new().jinit_StreamResult_1(dataOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        copyTransformer.transform_2(domSource, streamResult)
        if JThrowable.any_pending and JThrowable.pending != null: break
        dataOutputStream.flush_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(e)
        return
    if true:
        StreamUtil.getInstance_0().close_1(dataOutputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

