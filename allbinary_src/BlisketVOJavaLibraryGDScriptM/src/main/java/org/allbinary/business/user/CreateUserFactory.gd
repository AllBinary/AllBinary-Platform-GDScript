# Generated Code Do Not Modify
# package org.allbinary.business.user
class_name CreateUserFactory
extends JObject

const jinterfaces_CreateUserFactory = " "
const jclassname_CreateUserFactory = "org.allbinary.business.user.CreateUserFactory"

func jfields_CreateUserFactory():
    return self

func jinit_CreateUserFactory_0():
    super.jinit_JObject_0()
    self.jfields_CreateUserFactory()
    pass
    return self

static func getInstance_1(hashMap):
    if (hashMap != null):
        var roleString = hashMap.get_1(J.d_toString_0(UserRoleData.NAME))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (not StringValidationUtil.getInstance_0().isEmpty_1(roleString)):
            var role = UserRoleB.getRole_1(roleString)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            return role.getUserFactory_0().getInstance_1(hashMap)
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1("No Role Specified"))
            return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Null HashMap"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

