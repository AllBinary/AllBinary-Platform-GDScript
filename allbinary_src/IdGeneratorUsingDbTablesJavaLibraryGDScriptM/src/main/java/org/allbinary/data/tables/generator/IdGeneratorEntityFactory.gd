# Generated Code Do Not Modify
# package org.allbinary.data.tables.generator
class_name IdGeneratorEntityFactory
extends JObject

const jinterfaces_IdGeneratorEntityFactory = " "
const jclassname_IdGeneratorEntityFactory = "org.allbinary.data.tables.generator.IdGeneratorEntityFactory"

func jfields_IdGeneratorEntityFactory():
    return self

func jinit_IdGeneratorEntityFactory_0():
    super.jinit_JObject_0()
    self.jfields_IdGeneratorEntityFactory()
    pass
    return self

static func getInstance_0():
    while true:
        var jreturnN66650 = IdGeneratorEntity.new().jinit_IdGeneratorEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN66650
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        logUtil.put_4(commonStrings.EXCEPTION, "ServerLicenseRequestEntityFactory", commonStrings.GET_INSTANCE, e)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

