# Generated Code Do Not Modify
# package org.apache.commons.fileupload
class_name FileItemUtil
extends JObject

const jinterfaces_FileItemUtil = " "
const jclassname_FileItemUtil = "org.apache.commons.fileupload.FileItemUtil"
var logUtil = null
var DEFAULT_CHARSET = "ISO-8859-1"
static var instance = null
static func jget_instance():
    jclinit_FileItemUtil()
    return instance
static func jset_instance(value):
    jclinit_FileItemUtil()
    instance = value
    return value

static var jclinitstate_FileItemUtil = false
static func jclinit_FileItemUtil():
    if jclinitstate_FileItemUtil:
        return
    jclinitstate_FileItemUtil = true
    instance = FileItemUtil.new().jinit_FileItemUtil_0()

func jfields_FileItemUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_FileItemUtil_0():
    jclinit_FileItemUtil()
    super.jinit_JObject_0()
    self.jfields_FileItemUtil()
    return self

static func getInstance_0():
    jclinit_FileItemUtil()
    return FileItemUtil.instance

func getString_1_byteArr(byteArray):
    return J.jnewstring(byteArray, self.DEFAULT_CHARSET)

func getString_1_FileItemStream(fileItem):
    return J.jnewstring(getBytes_1(fileItem), self.DEFAULT_CHARSET)

func getBytes_1(fileItem):
    var streamUtil = StreamUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var inputStream = null
    var outputStream = null
    while true:
        inputStream = fileItem.openStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        outputStream = ByteArrayOutputStream.new().jinit_ByteArrayOutputStream_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if fileItem.isFormField_0():
            self.logUtil.putF_3((J.jstrs("FileItemStream FieldName: ") + J.jstr(fileItem.getFieldName_0())), self, "write()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1("Uploaded File FieldName: ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(fileItem.getFieldName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(" name = ")
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(fileItem.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, "write()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        outputStream = streamUtil.get_3(inputStream, outputStream, J.jnewarray(16384, 0))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68505 = outputStream.toByteArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68505
        break
    if true:
        streamUtil.close_1(outputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        streamUtil.close_1(inputStream)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func write_2(fileItem, file):
    fileItem.write_1(AbFileNativeUtil.get_1(file))
    if JThrowable.any_pending and JThrowable.pending != null: return

