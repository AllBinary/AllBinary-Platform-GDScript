# Generated Code Do Not Modify
# package org.allbinary.logic.io
class_name SmallDelete
extends JObject

const jinterfaces_SmallDelete = " "
const jclassname_SmallDelete = "org.allbinary.logic.io.SmallDelete"
var logUtil = null
var commonStrings = null
var fileName = null
var string = null

func jfields_SmallDelete():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_SmallDelete_1(fileName):
    super.jinit_JObject_0()
    self.jfields_SmallDelete()
    self.fileName = fileName
    self.string = AbFileSystem.getInstance_0().readAsString_1(fileName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func deleteAtStart_2(start, end):
    while true:
        var beginIndex = 0
        var endIndex = 0
        beginIndex = J.s_indexOf_1(self.string, start)
        if JThrowable.any_pending and JThrowable.pending != null: break
        endIndex = J.s_indexOf_1(self.string, end)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((((endIndex > beginIndex) and (beginIndex >= 0)) and (endIndex >= 0)) and (beginIndex < 10)) and (endIndex < 525)):
            var text = J.s_substring_2(self.string, endIndex, J.s_length_0(self.string))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var idFile = FileOutputStream.new().jinit_FileOutputStream_1(self.fileName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var idOutData = DataOutputStream.new().jinit_DataOutputStream_1(idFile)
            if JThrowable.any_pending and JThrowable.pending != null: break
            idOutData.writeBytes_1(text)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return true
        if JThrowable.any_pending and JThrowable.pending != null: break
        return false
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().IDLOGGING):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "deleteAtStart", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func deleteBetween_3(start, end, newText):
    while true:
        var beginIndex = 0
        var endIndex = 0
        beginIndex = J.s_indexOf_1(self.string, start)
        if JThrowable.any_pending and JThrowable.pending != null: break
        endIndex = J.s_indexOf_1(self.string, end)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (((((endIndex > beginIndex) and (beginIndex >= 0)) and (endIndex >= 0)) and (beginIndex < 50)) and (endIndex < 425)):
            var newStart = J.s_substring_2(self.string, 0, beginIndex)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var text = J.s_substring_2(self.string, (((int(endIndex + J.s_length_0(end)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), J.s_length_0(self.string))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var idFile = FileOutputStream.new().jinit_FileOutputStream_1(self.fileName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var idOutData = DataOutputStream.new().jinit_DataOutputStream_1(idFile)
            if JThrowable.any_pending and JThrowable.pending != null: break
            idOutData.writeBytes_1((J.jstrs((J.jstrs(newStart) + J.jstrs(newText))) + J.jstrs(text)))
            if JThrowable.any_pending and JThrowable.pending != null: break
            return true
        if JThrowable.any_pending and JThrowable.pending != null: break
        return false
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().IDLOGGING):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "deleteAtStart", e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

