# Generated Code Do Not Modify
# package org.allbinary.data.generator
class_name UniqueIdGenerator
extends JObject

const jinterfaces_UniqueIdGenerator = " IdGeneratorInterface "
const jclassname_UniqueIdGenerator = "org.allbinary.data.generator.UniqueIdGenerator"
var logUtil = null
var newFile = null
var id = 0
static var EXT = ".unq"
static func jget_EXT():
    return EXT
static func jset_EXT(value):
    EXT = value
    return value

func jfields_UniqueIdGenerator():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_UniqueIdGenerator_0():
    super.jinit_JObject_0()
    self.jfields_UniqueIdGenerator()
    pass
    return self

func initialize_1(value):
    while true:
        self.newFile.createNewFile_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var idData = DataOutputStreamFactory.getInstance_0().getInstanceForAbFile_1(self.newFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        idData.writeLong_1(value)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().IDLOGGING):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "initialize", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setFile_2(filePathName, name):
    self.newFile = AbFile.createAbFile_1(filePathName)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getNext_0():
    var idData = null
    var idOutData = null
    while true:
        var idFile = AbFileInputStream.createFromAbFile_1(self.newFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        idData = AbDataInputStream.new().jinit_AbDataInputStream_1(idFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.id = idData.readLong_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var idOutFile = AbFileOutputStream.createFromAbFile_1(self.newFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        idOutData = AbDataOutputStream.new().jinit_AbDataOutputStream_1(idOutFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        idOutData.writeLong_1((self.id + 1))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var idLong = self.id
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69654 = J.d_toString_0(idLong)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69654
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().IDLOGGING):
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(commonStrings.EXCEPTION, self, "getNext", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return "Error"
    if true:
        StreamUtil.getInstance_0().close_1(idData)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        StreamUtil.getInstance_0().close_1(idOutData)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

