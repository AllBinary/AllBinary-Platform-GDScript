# Generated Code Do Not Modify
# package org.allbinary.business.user.role
class_name UserRoleB
extends UserRole

const jinterfaces_UserRoleB = " "
const jclassname_UserRoleB = "org.allbinary.business.user.role.UserRoleB"
static var roleVector = null
static func jget_roleVector():
    jclinit_UserRoleB()
    return roleVector
static func jset_roleVector(value):
    jclinit_UserRoleB()
    roleVector = value
    return value

static var jclinitstate_UserRoleB = false
static func jclinit_UserRoleB():
    if jclinitstate_UserRoleB:
        return
    jclinitstate_UserRoleB = true
    roleVector = BasicArrayListD.new().jinit_BasicArrayListD_0()

func jfields_UserRoleB():
    return self

func jinit_UserRoleB_2(aBasicUserRole, aUserFactoryInterface):
    jclinit_UserRoleB()
    super.jinit_UserRole_2(aBasicUserRole, aUserFactoryInterface)
    self.jfields_UserRoleB()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    UserRoleB.roleVector.add_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func getRole_1(role):
    jclinit_UserRoleB()
    UserRoleFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not StringValidationUtil.getInstance_0().isEmpty_1(role)):
        var roleVector = UserRoleB.getAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var size = roleVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < size):
                var userRole = roleVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if (J.s_compareTo_1(role, J.d_toString_0(userRole)) == 0):
                    return userRole
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Unable to get role - Unknown Role = ") + J.jstrs(role))))
    return J.jnil()

static func getAll_0():
    jclinit_UserRoleB()
    UserRoleFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return UserRoleB.roleVector

