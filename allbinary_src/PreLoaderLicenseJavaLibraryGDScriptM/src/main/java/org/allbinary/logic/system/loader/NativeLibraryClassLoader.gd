# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader
class_name NativeLibraryClassLoader
extends ClassLoader

const jinterfaces_NativeLibraryClassLoader = " "
const jclassname_NativeLibraryClassLoader = "org.allbinary.logic.system.loader.NativeLibraryClassLoader"
var message = "This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries"

func jfields_NativeLibraryClassLoader():
    return self

func jinit_NativeLibraryClassLoader_1(parent):
    super.jinit_ClassLoader_1(parent)
    self.jfields_NativeLibraryClassLoader()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

