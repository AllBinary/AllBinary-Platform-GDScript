# Generated Code Do Not Modify
# package org.allbinary.business.user.role
class_name UserRole
extends JObject

const jinterfaces_UserRole = " Serializable "
const jclassname_UserRole = "org.allbinary.business.user.role.UserRole"
var basicUserRole = null
var userFactoryInterface = null

func jfields_UserRole():
    return self

func jinit_UserRole_2(aBasicUserRole, aUserFactoryInterface):
    super.jinit_JObject_0()
    self.jfields_UserRole()
    self.basicUserRole = aBasicUserRole
    self.userFactoryInterface = aUserFactoryInterface
    return self

func toString_0():
    return J.d_toString_0(self.basicUserRole)

func getBasicUserRole_0():
    return self.basicUserRole

func getUserFactory_0():
    return self.userFactoryInterface

func getSessionTimeout_0():
    return self.basicUserRole.getSessionTimeout_0()

func getSessionInactivityTimeout_0():
    return self.basicUserRole.getSessionInactivityTimeout_0()

