# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader
class_name AbeFactory
extends JObject

const jinterfaces_AbeFactory = " "
const jclassname_AbeFactory = "org.allbinary.logic.system.loader.AbeFactory"
var logUtil = null
var useCustomLoader = false
static var instance = null
static func jget_instance():
    jclinit_AbeFactory()
    return instance
static func jset_instance(value):
    jclinit_AbeFactory()
    instance = value
    return value

static var jclinitstate_AbeFactory = false
static func jclinit_AbeFactory():
    if jclinitstate_AbeFactory:
        return
    jclinitstate_AbeFactory = true
    instance = AbeFactory.new().jinit_AbeFactory_0()

func jfields_AbeFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_AbeFactory()
    return AbeFactory.instance

func jinit_AbeFactory_0():
    jclinit_AbeFactory()
    super.jinit_JObject_0()
    self.jfields_AbeFactory()
    pass
    return self

func getInstance_2(abeClientInformation, className):
    while true:
        var jreturnN67830 = getClass_2(abeClientInformation, className).newInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67830
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADERERROR):
            self.logUtil.put_4((J.jstrs("Failure for: ") + J.jstrs(className)), self, "getInstance(classname)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADERERROR):
            self.logUtil.put_4((J.jstrs("Failure for: ") + J.jstrs(className)), self, "getInstance(classname)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getInstance_4(abeClientInformation, className, classes, params):
    var constructor = null
    while true:
        var parent = WebappClassLoaderInfo.getLoader_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if self.useCustomLoader:
            var loader = AbeClassLoader.new().jinit_AbeClassLoader_2(parent, AbKeys.getInstance_0().getKey_2(abeClientInformation, className))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var myClass = loader.loadClass_1(className)
            if JThrowable.any_pending and JThrowable.pending != null: break
            constructor = myClass.getConstructor_1(classes)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN68724 = constructor.newInstance_1(params)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN68724
        else:
            var myClass = parent.loadClass_1(className)
            if JThrowable.any_pending and JThrowable.pending != null: break
            constructor = myClass.getConstructor_1(classes)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var jreturnN68495 = constructor.newInstance_1(params)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return jreturnN68495
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADERERROR):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("Failure for: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(className)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(CommonSeps.getInstance_0().SPACE)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(ConstructorUtil.view_2(constructor, CommonSeps.getInstance_0().NEW_LINE))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(J.d_toString_0(stringBuffer), self, "getInstance(className,params)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADERERROR):
            var stringBuffer = StringMaker.new().jinit_StringMaker_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1("Failure for: ")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(className)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(CommonSeps.getInstance_0().SPACE)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(ConstructorUtil.view_2(constructor, CommonSeps.getInstance_0().NEW_LINE))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4(J.d_toString_0(stringBuffer), self, "getInstance(className,params)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getClass_2(abeClientInformation, className):
    while true:
        var parent = WebappClassLoaderInfo.getLoader_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if self.useCustomLoader:
            var loader = AbeClassLoader.new().jinit_AbeClassLoader_2(parent, AbKeys.getInstance_0().getKey_2(abeClientInformation, className))
            if JThrowable.any_pending and JThrowable.pending != null: break
            var c = loader.loadClass_1(className)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return c
        else:
            var c = parent.loadClass_1(className)
            if JThrowable.any_pending and JThrowable.pending != null: break
            return c
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "LicensingException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADERERROR):
            self.logUtil.put_4((J.jstrs("Failure for: ") + J.jstrs(className)), self, "getClass(className)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADERERROR):
            self.logUtil.put_4((J.jstrs("Failure for: ") + J.jstrs(className)), self, "getClass(className)", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

