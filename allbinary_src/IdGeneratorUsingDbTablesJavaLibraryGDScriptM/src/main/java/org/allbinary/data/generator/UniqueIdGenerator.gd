# Generated Code Do Not Modify
# package org.allbinary.data.generator
class_name UniqueIdGenerator
extends JObject

const jinterfaces_UniqueIdGenerator = " IdGeneratorInterface "
const jclassname_UniqueIdGenerator = "org.allbinary.data.generator.UniqueIdGenerator"
var logUtil = null
var idGeneratorEntity = null
var name = null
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
    self.idGeneratorEntity = IdGeneratorEntityFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initialize_1(value):
    while true:
        var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(self.name)
        if JThrowable.any_pending and JThrowable.pending != null: break
        vector.add_1(J.d_toString_0(Long.valueOf_1(value)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.idGeneratorEntity.insert_1(vector)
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
    self.name = name

func getNext_0():
    while true:
        var idLong = self.idGeneratorEntity.get_1(self.name)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var newValue = Long.valueOf_1((J.d_longValue_0(idLong) + 1))
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.idGeneratorEntity.update_2(self.name, newValue)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68600 = J.d_toString_0(idLong)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68600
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
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

