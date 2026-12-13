# Generated Code Do Not Modify
# package org.allbinary.logic.io
class_name LineReader
extends JObject

const jinterfaces_LineReader = " "
const jclassname_LineReader = "org.allbinary.logic.io.LineReader"
var logUtil = null
var commonStrings = null
var fileName = null
var string = null
var index = 0
var idFile = null
var idData = null

func jfields_LineReader():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_LineReader_1(fileName):
    super.jinit_JObject_0()
    self.jfields_LineReader()
    while true:
        var bytes = J.jnewarray(100000, 0)
        self.fileName = fileName
        self.idFile = AbFileInputStream.new().jinit_AbFileInputStream_1(fileName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.idFile.read_1(bytes)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.string = J.jnewstring(bytes)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4((J.jstrs("File: ") + J.jstrs(fileName)), self, "LineReader", e)
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if true:
            pass
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func hasNext_0():
    while true:
        var nextIndex = J.s_indexOf_2(self.string, CommonSeps.getInstance_0().NEW_LINE, self.index)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (nextIndex == (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
            return false
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "hasNext", e)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if true:
            pass
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func next_0():
    while true:
        var nextIndex = J.s_indexOf_2(self.string, CommonSeps.getInstance_0().NEW_LINE, self.index)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (nextIndex == (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
            JThrowable.jraise(Exception.new().jinit_Exception_1("next() should have been called first"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var temp = J.s_substring_2(self.string, self.index, nextIndex)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.index = (((int(nextIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return temp
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "next", e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            pass
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

