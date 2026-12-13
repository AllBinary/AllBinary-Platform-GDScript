# Generated Code Do Not Modify
# package org.allbinary.logic.java.anyType.clazz.loader
class_name ClassLoaderUtil
extends JObject

const jinterfaces_ClassLoaderUtil = " "
const jclassname_ClassLoaderUtil = "org.allbinary.logic.java.anyType.clazz.loader.ClassLoaderUtil"

func jfields_ClassLoaderUtil():
    return self

func jinit_ClassLoaderUtil_0():
    super.jinit_JObject_0()
    self.jfields_ClassLoaderUtil()
    pass
    return self

static func getName_1(anyType):
    var classLoader = J.d_getClass_0(anyType).getClassLoader_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (classLoader != null):
        return (J.jstrs("ClassLoader: ") + J.jstrs(J.d_getClass_0(classLoader).getName_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    JThrowable.jraise(Exception.new().jinit_Exception_1("Unable to get ClassLoader"))
    return J.jnil()

