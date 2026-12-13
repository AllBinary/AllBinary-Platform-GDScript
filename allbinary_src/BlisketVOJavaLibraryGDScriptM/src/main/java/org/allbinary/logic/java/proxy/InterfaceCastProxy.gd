# Generated Code Do Not Modify
# package org.allbinary.logic.java.proxy
class_name InterfaceCastProxy
extends JObject

const jinterfaces_InterfaceCastProxy = " InvocationHandler "
const jclassname_InterfaceCastProxy = "org.allbinary.logic.java.proxy.InterfaceCastProxy"
var anyType = null

func jfields_InterfaceCastProxy():
    return self

func jinit_InterfaceCastProxy_1(anyType):
    super.jinit_JObject_0()
    self.jfields_InterfaceCastProxy()
    self.anyType = anyType
    return self

static func newInstance_1(anyType):
    return Proxy.newProxyInstance_3(J.d_getClass_0(anyType).getClassLoader_0(), J.d_getClass_0(anyType).getInterfaces_0(), InterfaceCastProxy.new().jinit_InterfaceCastProxy_1(anyType))

func invoke_3(proxyObject, proxyMethod, proxyArgs):
    var methodName = proxyMethod.getName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var realMethod = J.d_getClass_0(self.anyType).getMethod_2(methodName, proxyMethod.getParameterTypes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not realMethod.isAccessible_0()):
        realMethod.setAccessible_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return proxyMethod.invoke_2(self.anyType, proxyArgs)

