# Generated Code Do Not Modify
# package dynamic
class_name NativeLibraryHelper
extends JObject

const jinterfaces_NativeLibraryHelper = " "
const jclassname_NativeLibraryHelper = "dynamic.NativeLibraryHelper"
var library = null

func jfields_NativeLibraryHelper():
    return self

func jinit_NativeLibraryHelper_1(library):
    super.jinit_JObject_0()
    self.jfields_NativeLibraryHelper()
    self.library = library
    return self

func load_0():
    System.loadLibrary_1(self.library)
    if JThrowable.any_pending and JThrowable.pending != null: return

