# Generated Code Do Not Modify
# package org.allbinary.business.user
class_name NewUserFactory
extends JObject

const jinterfaces_NewUserFactory = " "
const jclassname_NewUserFactory = "org.allbinary.business.user.NewUserFactory"

func jfields_NewUserFactory():
    return self

func jinit_NewUserFactory_0():
    super.jinit_JObject_0()
    self.jfields_NewUserFactory()
    pass
    return self

static func getInstance_0():
    return User.new().jinit_User_0()

static func getInstance_1(transformInfoInterface):
    var httpTransformInfoInterface = transformInfoInterface
    var httpServletRequest = httpTransformInfoInterface.getPageContext_0().getRequest_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = RequestParams.new().jinit_RequestParams_1(httpServletRequest).toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var role = httpTransformInfoInterface.getPropertiesHashMap_0().get_1(J.d_toString_0(UserRoleData.NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(J.d_toString_0(UserRoleData.NAME), role)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return CreateUserFactory.getInstance_1(hashMap)

static func getInstance_2(httpServletRequest, propertiesHashMap):
    if (propertiesHashMap != null):
        var requestHashMap = RequestParams.new().jinit_RequestParams_1(httpServletRequest).toHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var roleString = propertiesHashMap.get_1(J.d_toString_0(UserRoleData.NAME))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        requestHashMap.put_2(J.d_toString_0(UserRoleData.NAME), roleString)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return CreateUserFactory.getInstance_1(requestHashMap)
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Null HashMap"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

