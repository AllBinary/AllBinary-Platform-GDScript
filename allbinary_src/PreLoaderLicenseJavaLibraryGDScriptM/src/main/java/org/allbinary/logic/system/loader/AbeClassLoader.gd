# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader
class_name AbeClassLoader
extends ClassLoader

const jinterfaces_AbeClassLoader = " "
const jclassname_AbeClassLoader = "org.allbinary.logic.system.loader.AbeClassLoader"
var logUtil = null
var abCryptUtil = null
var LOAD_CLASS = "loadClass"
var ENCRYPTED_EXTENSION = null
var key = null
static var classes = null
static func jget_classes():
    jclinit_AbeClassLoader()
    return classes
static func jset_classes(value):
    jclinit_AbeClassLoader()
    classes = value
    return value
static var PATH = null
static func jget_PATH():
    jclinit_AbeClassLoader()
    return PATH
static func jset_PATH(value):
    jclinit_AbeClassLoader()
    PATH = value
    return value

static var jclinitstate_AbeClassLoader = false
static func jclinit_AbeClassLoader():
    if jclinitstate_AbeClassLoader:
        return
    jclinitstate_AbeClassLoader = true
    classes = StdUtil.getInstance_0().createHashMap_0()

func jfields_AbeClassLoader():
    self.logUtil = LogUtil.getInstance_0()
    self.abCryptUtil = AbCryptUtil.getInstance_0()
    self.ENCRYPTED_EXTENSION = (J.jstrs(AbPathData.getInstance_0().EXTENSION_SEP) + J.jstrs("abc"))
    return self

func jinit_AbeClassLoader_2(parent, key):
    jclinit_AbeClassLoader()
    super.jinit_ClassLoader_1(parent)
    self.jfields_AbeClassLoader()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.key = key
    AbeClassLoader.PATH = (J.jstrs(URLGLOBALS.getWebappPath_0()) + J.jstrs("WEB-INF/classes/"))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func findLoadedClass1_1(name):
    return AbeClassLoader.classes.get_1(name)

func loadClass_1(name):
    return loadClass_2(name, false)

func loadClass_2(name, resolve):
    var loadedWith = "findLoadedClass1"
    var logBuffer = LogBuffer.new().jinit_LogBuffer_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var myClass = findLoadedClass1_1(name)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (myClass == null):
            while true:
                loadedWith = "super.loadClass"
                var normalClass = super.loadClass_2(name, resolve)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (normalClass != null):
                    return normalClass
                break
            if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "ClassNotFoundException")):
                var e = JThrowable.take()
                logBuffer.add_1(LogFactory.getInstance_4((J.jstrs((J.jstrs((J.jstrs("Failed to Load Class: ") + J.jstrs(name))) + J.jstrs("\nwith: "))) + J.jstrs(loadedWith)), self, self.LOAD_CLASS, e))
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                var e = JThrowable.take()
                logBuffer.add_1(LogFactory.getInstance_4((J.jstrs((J.jstrs((J.jstrs("Failed to Load Class: ") + J.jstrs(name))) + J.jstrs("\nwith: "))) + J.jstrs(loadedWith)), self, self.LOAD_CLASS, e))
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "NoClassDefFoundError")):
                var e = JThrowable.take()
                logBuffer.add_1(LogFactory.getInstanceF_3((J.jstrs((J.jstrs((J.jstrs("NoClassDefFoundError Failed Loaded Class: ") + J.jstrs(name))) + J.jstrs("\nwith: "))) + J.jstrs(loadedWith)), self, self.LOAD_CLASS))
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            var classBytes = loadClassBytesFromFile_1(name)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (classBytes == null):
                JThrowable.jraise(ClassNotFoundException.new().jinit_ClassNotFoundException_1((J.jstrs((J.jstrs((J.jstrs("My Bytes not loaded for: ") + J.jstrs(name))) + J.jstrs("\nwith: "))) + J.jstrs("loadClassBytes"))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            myClass = defineClass_4(name, classBytes, 0, J.jlen(classBytes))
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (myClass == null):
                JThrowable.jraise(ClassNotFoundException.new().jinit_ClassNotFoundException_1((J.jstrs((J.jstrs((J.jstrs("My Class Not Defineable for: ") + J.jstrs(name))) + J.jstrs("\nwith: "))) + J.jstrs("loadClassBytes"))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            AbeClassLoader.classes.put_2(name, myClass)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            logBuffer.add_1(LogFactory.getInstanceF_3((J.jstrs((J.jstrs((J.jstrs("Already Loaded: ") + J.jstrs(name))) + J.jstrs("\nwith: "))) + J.jstrs(loadedWith)), self, self.LOAD_CLASS))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        resolveClass_1(myClass)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return myClass
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADERERROR):
            logBuffer.logAll_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            self.logUtil.put_4((J.jstrs((J.jstrs((J.jstrs("Failure loading: ") + J.jstrs(name))) + J.jstrs("\nwith: "))) + J.jstrs(loadedWith)), self, self.LOAD_CLASS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func loadClassBytesFromFile_1(name):
    var in_ = null
    var cname = StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        cname = (J.jstrs((J.jstr(AbeClassLoader.PATH) + J.jstrs(J.s_replace_2(name, 46, AbPathData.getInstance_0().SEPARATORCHAR)))) + J.jstrs(self.ENCRYPTED_EXTENSION))
        if JThrowable.any_pending and JThrowable.pending != null: break
        in_ = FileInputStream.new().jinit_FileInputStream_1(cname)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var decrypted = self.abCryptUtil.decrypt_2(in_, self.key)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return decrypted
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "IOException")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADERERROR):
            self.logUtil.put_4((J.jstrs((J.jstrs((J.jstrs("(Before LogBuffer Output) Failure loading Encrypted: ") + J.jstrs(name))) + J.jstrs(" File: "))) + J.jstrs(cname)), "AbeClassLoader", "loadClassBytes", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        StreamUtil.getInstance_0().close_1(in_)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var loadedWith = "loadClassBytes"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADERERROR):
            self.logUtil.put_4((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs("(Before LogBuffer Output) Failed to Loaded Class: ") + J.jstrs(name))) + J.jstrs(" File: "))) + J.jstrs(cname))) + J.jstrs("\nwith: "))) + J.jstrs(loadedWith)), self, "loadClassBytes", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "NoClassDefFoundError")):
        var e = JThrowable.take()
        var loadedWith = "loadClassBytes"
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADERERROR):
            self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs("(Before LogBuffer Output) NoClassDefFoundError Failed Loaded Class: ") + J.jstrs(name))) + J.jstrs(" File: "))) + J.jstrs(cname))) + J.jstrs("\nwith: "))) + J.jstrs(loadedWith)), self, "loadClassBytes")
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func oldLoadClass_2(name, resolve):
    var loadedWith = "findLoadedClass1"
    while true:
        var myClass = findLoadedClass1_1(name)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (myClass == null):
            while true:
                loadedWith = "super.loadClass"
                var normalClass = super.loadClass_2(name, resolve)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (normalClass != null):
                    return normalClass
                break
            if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "ClassNotFoundException")):
                var e = JThrowable.take()
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADER):
                    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Failed Loaded Class: ") + J.jstrs(name))) + J.jstrs(" with: "))) + J.jstrs(loadedWith)), self, self.LOAD_CLASS)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
                var e = JThrowable.take()
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADER):
                    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Failed Loaded Class: ") + J.jstrs(name))) + J.jstrs(" with: "))) + J.jstrs(loadedWith)), self, self.LOAD_CLASS)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            elif JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "NoClassDefFoundError")):
                var e = JThrowable.take()
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADER):
                    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Failed Loaded Class: ") + J.jstrs(name))) + J.jstrs(" with: "))) + J.jstrs(loadedWith)), self, self.LOAD_CLASS)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            loadedWith = "loadClassBytes"
            var classBytes = loadClassBytesFromFile_1(name)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (classBytes == null):
                JThrowable.jraise(ClassNotFoundException.new().jinit_ClassNotFoundException_1((J.jstrs("Bytes not loaded for: ") + J.jstrs(name))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            myClass = defineClass_4(name, classBytes, 0, J.jlen(classBytes))
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (myClass == null):
                JThrowable.jraise(ClassNotFoundException.new().jinit_ClassNotFoundException_1((J.jstrs("Class Not Defineable for: ") + J.jstrs(name))))
                break
            if JThrowable.any_pending and JThrowable.pending != null: break
            AbeClassLoader.classes.put_2(name, myClass)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADER):
                self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("Already Loaded: ") + J.jstrs(name))) + J.jstrs(" with: "))) + J.jstrs(loadedWith)), self, self.LOAD_CLASS)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        resolveClass_1(myClass)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return myClass
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().LOADERERROR):
            self.logUtil.put_4((J.jstrs("Failure loading: ") + J.jstrs(name)), "AbeClassLoader", self.LOAD_CLASS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

