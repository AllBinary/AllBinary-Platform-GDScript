# Generated Code Do Not Modify
# package org.allbinary.data.tables.user
class_name UserEntityFactory
extends JObject

const jinterfaces_UserEntityFactory = " "
const jclassname_UserEntityFactory = "org.allbinary.data.tables.user.UserEntityFactory"

func jfields_UserEntityFactory():
    return self

func jinit_UserEntityFactory_0():
    super.jinit_JObject_0()
    self.jfields_UserEntityFactory()
    pass
    return self

static func getInstance_0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var jreturnN67459 = UserEntity.new().jinit_UserEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67459
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            logUtil.put_4(commonStrings.EXCEPTION, "UserEntityFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

