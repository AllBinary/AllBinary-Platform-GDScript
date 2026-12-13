# Generated Code Do Not Modify
# package org.allbinary.logic.io.file
class_name FileListFetcher
extends JObject

const jinterfaces_FileListFetcher = " "
const jclassname_FileListFetcher = "org.allbinary.logic.io.file.FileListFetcher"
var subDirectory = null
static var instance = null
static func jget_instance():
    jclinit_FileListFetcher()
    return instance
static func jset_instance(value):
    jclinit_FileListFetcher()
    instance = value
    return value

static var jclinitstate_FileListFetcher = false
static func jclinit_FileListFetcher():
    if jclinitstate_FileListFetcher:
        return
    jclinitstate_FileListFetcher = true
    instance = FileListFetcher.new().jinit_FileListFetcher_0()

func jfields_FileListFetcher():
    self.subDirectory = SubDirectory.getInstance_0()
    return self

func jinit_FileListFetcher_0():
    jclinit_FileListFetcher()
    super.jinit_JObject_0()
    self.jfields_FileListFetcher()
    return self

static func getInstance_0():
    jclinit_FileListFetcher()
    return FileListFetcher.instance

func getFiles_1(path):
    while true:
        var files = self.subDirectory.search_1(AbFile.createAbFile_1(path))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return files
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        e.printStackTrace_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        System.out.println_1((J.jstrs((J.jstrs((J.jstrs("Error: ") + J.jstr(e))) + J.jstrs("\nMsg: "))) + J.jstrs(e.getMessage_0())))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func getFiles_2_String_StringArr(path, includeExtensions):
    while true:
        var includeExtensionBasicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(includeExtensions)
        if true:
            var index = 0
            while (index < size):
                includeExtensionBasicArrayList.add_1(includeExtensions[index])
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var visitorFileFilter = VisitorFileFilter.new().jinit_VisitorFileFilter_1(DirectoryOrIncludeFileExtensionBooleanFileVisitor.new().jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1(includeExtensionBasicArrayList))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var files = self.subDirectory.search_2(visitorFileFilter, AbFile.createAbFile_1(path))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return files
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        e.printStackTrace_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        System.out.println_1((J.jstrs((J.jstrs((J.jstrs("Error: ") + J.jstr(e))) + J.jstrs("\nMsg: "))) + J.jstrs(e.getMessage_0())))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func getFiles_2_String_String(path, includeExtension):
    while true:
        var includeExtensionBasicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        includeExtensionBasicArrayList.add_1(includeExtension)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var visitorFileFilter = VisitorFileFilter.new().jinit_VisitorFileFilter_1(DirectoryOrIncludeFileExtensionBooleanFileVisitor.new().jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1(includeExtensionBasicArrayList))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var files = self.subDirectory.search_2(visitorFileFilter, AbFile.createAbFile_1(path))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return files
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        e.printStackTrace_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        System.out.println_1((J.jstrs((J.jstrs((J.jstrs("Error: ") + J.jstr(e))) + J.jstrs("\nMsg: "))) + J.jstrs(e.getMessage_0())))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func getFiles_3(path, pathIncludes, includeExtension):
    while true:
        var includeExtensionBasicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        includeExtensionBasicArrayList.add_1(includeExtension)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var visitorFileFilter = VisitorFileFilter.new().jinit_VisitorFileFilter_1(DirectoryOrIncludeFileExtensionBooleanFileVisitor.new().jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2(includeExtensionBasicArrayList, pathIncludes))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var files = self.subDirectory.search_2(visitorFileFilter, AbFile.createAbFile_1(path))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return files
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        e.printStackTrace_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        System.out.println_1((J.jstrs((J.jstrs((J.jstrs("Error: ") + J.jstr(e))) + J.jstrs("\nMsg: "))) + J.jstrs(e.getMessage_0())))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func getTrackedFiles_2_String_StringArr(path, includeExtensions):
    while true:
        var includeExtensionBasicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = J.jlen(includeExtensions)
        if true:
            var index = 0
            while (index < size):
                includeExtensionBasicArrayList.add_1(includeExtensions[index])
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var visitorFileFilter = VisitorFileFilter.new().jinit_VisitorFileFilter_1(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.new().jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(includeExtensionBasicArrayList))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var files = self.subDirectory.search_2(visitorFileFilter, AbFile.createAbFile_1(path))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return files
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        e.printStackTrace_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        System.out.println_1((J.jstrs((J.jstrs((J.jstrs("Error: ") + J.jstr(e))) + J.jstrs("\nMsg: "))) + J.jstrs(e.getMessage_0())))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func getTrackedFiles_2_String_String(path, includeExtension):
    while true:
        var includeExtensionBasicArrayList = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        includeExtensionBasicArrayList.add_1(includeExtension)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var visitorFileFilter = VisitorFileFilter.new().jinit_VisitorFileFilter_1(DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor.new().jinit_DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor_1(includeExtensionBasicArrayList))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var files = self.subDirectory.search_2(visitorFileFilter, AbFile.createAbFile_1(path))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return files
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        e.printStackTrace_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        System.out.println_1((J.jstrs((J.jstrs((J.jstrs("Error: ") + J.jstr(e))) + J.jstrs("\nMsg: "))) + J.jstrs(e.getMessage_0())))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

func getDirectories_1(path):
    while true:
        var visitorFileFilter = VisitorFileFilter.new().jinit_VisitorFileFilter_1(DirectoryBooleanFileVisitor.new().jinit_DirectoryBooleanFileVisitor_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var files = self.subDirectory.search_2(visitorFileFilter, AbFile.createAbFile_1(path))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return files
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        e.printStackTrace_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        System.out.println_1((J.jstrs((J.jstrs((J.jstrs("Error: ") + J.jstr(e))) + J.jstrs("\nMsg: "))) + J.jstrs(e.getMessage_0())))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.jnil()

