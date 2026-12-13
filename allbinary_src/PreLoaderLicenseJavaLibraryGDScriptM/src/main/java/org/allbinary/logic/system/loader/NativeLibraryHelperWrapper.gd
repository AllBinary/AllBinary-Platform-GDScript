# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader
class_name NativeLibraryHelperWrapper
extends JObject

const jinterfaces_NativeLibraryHelperWrapper = " "
const jclassname_NativeLibraryHelperWrapper = "org.allbinary.logic.system.loader.NativeLibraryHelperWrapper"
var libraryName = null
var loader = null
var anyType = null

func jfields_NativeLibraryHelperWrapper():
    return self

func jinit_NativeLibraryHelperWrapper_1(libraryName):
    super.jinit_JObject_0()
    self.jfields_NativeLibraryHelperWrapper()
    setLibraryName_1(libraryName)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func load_0():
    var params = J.jnewarray(1, null)
    params[0] = getLibraryName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var classes = J.jnewarray(1, null)
    classes[0] = J.d_getClass_0(getLibraryName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.loader = NativeLibraryClassLoader.new().jinit_NativeLibraryClassLoader_1(getClass_0().getClassLoader_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var myClass = self.loader.loadClass_1("dynamic.NativeLibraryHelper")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var constructor = myClass.getConstructor_1(classes)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.anyType = constructor.newInstance_1(params)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var method = J.d_getClass_0(self.anyType).getMethod_2(commonStrings.LOAD, null)
    if JThrowable.any_pending and JThrowable.pending != null: return
    method.invoke_2(self.anyType, null)
    if JThrowable.any_pending and JThrowable.pending != null: return

func unload_0():
    self.anyType = null
    self.loader = null
    System.gc_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    System.gc_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_0():
    return (J.jstrs("Library: ") + J.jstr(getLibraryName_0()))

func getLibraryName_0():
    return self.libraryName

func setLibraryName_1(libraryName):
    self.libraryName = libraryName

