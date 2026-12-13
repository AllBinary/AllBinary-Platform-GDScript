# Generated Code Do Not Modify
# package org.allbinary.logic.io
class_name SmallInsert
extends JObject

const jinterfaces_SmallInsert = " "
const jclassname_SmallInsert = "org.allbinary.logic.io.SmallInsert"
var logUtil = null
var commonStrings = null
var fileName = null
var string = null

func jfields_SmallInsert():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_SmallInsert_1(fileName):
    super.jinit_JObject_0()
    self.jfields_SmallInsert()
    self.fileName = fileName
    self.string = AbFileSystem.getInstance_0().readAsString_1(fileName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func atBeginning_1(text):
    while true:
        var idFile = FileOutputStream.new().jinit_FileOutputStream_1(self.fileName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var idOutData = DataOutputStream.new().jinit_DataOutputStream_1(idFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        idOutData.writeBytes_1((J.jstrs(text) + J.jstrs(self.string)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().IDLOGGING):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "insertAtBeginning", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func after_2(text, after):
    while true:
        var index = J.s_indexOf_1(self.string, after)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (index < 0):
            System.out.println_1((J.jstrs((J.jstrs((J.jstrs("No such start: ") + J.jstrs(after))) + J.jstrs(" in: "))) + J.jstrs(self.string)))
            if JThrowable.any_pending and JThrowable.pending != null: break
            return false
        if JThrowable.any_pending and JThrowable.pending != null: break
        index = (((int(index + J.s_length_0(after)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var start = J.s_substring_2(self.string, 0, index)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var end = J.s_substring_2(self.string, (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.s_length_0(self.string))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var idFile = FileOutputStream.new().jinit_FileOutputStream_1(self.fileName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var idOutData = DataOutputStream.new().jinit_DataOutputStream_1(idFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        idOutData.writeBytes_1((J.jstrs((J.jstrs(start) + J.jstrs(text))) + J.jstrs(end)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        idOutData.close_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        idFile.close_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().IDLOGGING):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "after", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func atEnd_1(text):
    while true:
        var idFile = FileOutputStream.new().jinit_FileOutputStream_1(self.fileName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var idOutData = DataOutputStream.new().jinit_DataOutputStream_1(idFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        idOutData.writeBytes_1((J.jstrs(self.string) + J.jstrs(text)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().IDLOGGING):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "insertAtEnd", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

