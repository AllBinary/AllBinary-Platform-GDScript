# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload
class_name AbFileItem
extends JObject

const jinterfaces_AbFileItem = " FileItem "
const jclassname_AbFileItem = "org.allbinary.logic.communication.http.file.upload.AbFileItem"
var logUtil = null
var commonStrings = null
var name = null
var fieldName = null
var byteArray = null

func jfields_AbFileItem():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_AbFileItem_3(name, fieldName, byteArray):
    super.jinit_JObject_0()
    self.jfields_AbFileItem()
    self.name = name
    self.fieldName = fieldName
    self.byteArray = byteArray
    return self

func getInputStream_0():
    JThrowable.jraise(IOException.new().jinit_IOException_1(self.commonStrings.NOT_IMPLEMENTED))
    return J.jnil()

func getContentType_0():
    return J.jnil()

func getName_0():
    return self.name

func isInMemory_0():
    return true

func getSize_0():
    return J.jlen(self.byteArray)

func get_0():
    return self.byteArray

func getString_1(encoding):
    return J.jnewstring(self.byteArray, encoding)

func getString_0():
    while true:
        var jreturnN69609 = FileItemUtil.getInstance_0().getString_1(self.byteArray)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69609
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().HTTPERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getString", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func write_1_File(file):
    JThrowable.jraise(Exception.new().jinit_Exception_1(self.commonStrings.NOT_IMPLEMENTED))
    return

func write_1_AbFile(file):
    JThrowable.jraise(Exception.new().jinit_Exception_1(self.commonStrings.NOT_IMPLEMENTED))
    return

func delete_0():
    ForcedLogUtil.log_2(self.commonStrings.NOT_IMPLEMENTED, "delete()")
    if JThrowable.any_pending and JThrowable.pending != null: return

func getFieldName_0():
    return self.fieldName

func setFieldName_1(name):
    self.fieldName = name

func isFormField_0():
    if StringValidationUtil.getInstance_0().isEmpty_1(self.fieldName):
        return false
    else:
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false

func setFormField_1(state):
    pass

func getOutputStream_0():
    JThrowable.jraise(IOException.new().jinit_IOException_1(self.commonStrings.NOT_IMPLEMENTED))
    return J.jnil()

func getHeaders_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(self.commonStrings.NOT_IMPLEMENTED))
    return J.jnil()

func setHeaders_1(fih):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_1(self.commonStrings.NOT_IMPLEMENTED))
    return

