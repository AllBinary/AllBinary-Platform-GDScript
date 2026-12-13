# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory
class_name Directory
extends JObject

const jinterfaces_Directory = " "
const jclassname_Directory = "org.allbinary.logic.io.file.directory.Directory"
static var instance = null
static func jget_instance():
    jclinit_Directory()
    return instance
static func jset_instance(value):
    jclinit_Directory()
    instance = value
    return value

static var jclinitstate_Directory = false
static func jclinit_Directory():
    if jclinitstate_Directory:
        return
    jclinitstate_Directory = true
    instance = Directory.new().jinit_Directory_0()

func jfields_Directory():
    return self

static func getInstance_0():
    jclinit_Directory()
    return Directory.instance

func jinit_Directory_0():
    jclinit_Directory()
    super.jinit_JObject_0()
    self.jfields_Directory()
    pass
    return self

func create_1_AbPath(directoryAbPath):
    return create_1_String(directoryAbPath.toFileSystemString_0())

func remove_1_AbPath(existingDirectoryAbPath):
    remove_1_String(existingDirectoryAbPath.toFileSystemString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func create_1_String(directory):
    while true:
        var directoryFile = FileFactory.getInstance_0().getInstance_1(directory)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not directoryFile.isDirectory_0()):
            PreLogUtil.put_3((J.jstrs("Creating Directories: ") + J.jstrs(directory)), self, "create")
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not directoryFile.mkdirs_0()):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        PreLogUtil.putOE_4((J.jstrs("Error Creating Directories: ") + J.jstrs(directory)), self, "create", e)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func remove_1_String(existingDirectory):
    var existingDirectoryFile = FileFactory.getInstance_0().getInstance_1(existingDirectory)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if existingDirectoryFile.isDirectory_0():
        if (J.jlen(existingDirectoryFile.list_0()) > 0):
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs((J.jstrs("Did not remove category: ") + J.jstrs(existingDirectory))) + J.jstrs(" because files exist"))))
            return
        elif existingDirectoryFile.delete_0():
            PreLogUtil.put_3((J.jstrs("Successfully Removed: ") + J.jstrs(existingDirectory)), "Directory", "remove")
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Category Directory Is Missing:") + J.jstrs(existingDirectory))))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func search_2_FileFilter_AbFile(fileFilter, file):
    return search_3_FileFilter_AbFile_boolean(fileFilter, file, false)

func search_3_FileFilter_AbFile_boolean(fileFilter, file, isRecursiveSearch):
    var fileList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var recursiveFileList = null
    if file.isDirectory_0():
        var fileArray = file.listFilesFileFilter_1(fileFilter)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (fileArray == null):
            return fileList
        var files = FileWrapperUtil.wrapFiles_1(fileArray)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (files == null):
            return fileList
        var size = J.jlen(files)
        if true:
            var index = 0
            while (index < size):
                fileList.add_1(files[index])
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if isRecursiveSearch:
                    recursiveFileList = search_3_FileFilter_AbFile_boolean(fileFilter, files[index], isRecursiveSearch)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    fileList.addAllList_1(recursiveFileList)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return fileList

func search_1(file):
    return search_2_AbFile_boolean(file, false)

func search_2_AbFile_boolean(file, isRecursiveSearch):
    var fileList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var recursiveFileList = null
    if file.isDirectory_0():
        var fileArray = file.listFiles_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (fileArray == null):
            return fileList
        var files = FileWrapperUtil.wrapFiles_1(fileArray)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (files == null):
            return fileList
        if true:
            var index = 0
            while (index < J.jlen(files)):
                fileList.add_1(files[index])
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if isRecursiveSearch:
                    recursiveFileList = search_2_AbFile_boolean(files[index], isRecursiveSearch)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    fileList.addAllList_1(recursiveFileList)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return fileList

func search_2_String_AbFile(searchValue, file):
    return search_3_String_AbFile_boolean(searchValue, file, false)

func search_3_String_AbFile_boolean(searchValue, file, isRecursiveSearch):
    var fileList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var recursiveFileList = null
    if file.isDirectory_0():
        var fileArray = file.listFiles_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (fileArray == null):
            return fileList
        var files = FileWrapperUtil.wrapFiles_1(fileArray)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (files == null):
            return fileList
        if true:
            var index = 0
            while (index < J.jlen(files)):
                if (J.s_indexOf_1(files[index].getPath_0(), searchValue) >= 0):
                    fileList.add_1(files[index])
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if isRecursiveSearch:
                    recursiveFileList = search_3_String_AbFile_boolean(searchValue, files[index], isRecursiveSearch)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                    fileList.addAllList_1(recursiveFileList)
                    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return fileList

func search_2_int_AbFile(level, file):
    return search_3_int_AbFile_boolean(level, file, false)

func search_3_int_AbFile_boolean(level, file, isRecursiveSearch):
    var fileList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var recursiveFileList = null
    if file.isDirectory_0():
        var fileArray = file.listFiles_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (fileArray == null):
            return fileList
        var files = FileWrapperUtil.wrapFiles_1(fileArray)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (files == null):
            return fileList
        if true:
            var index = 0
            while (index < J.jlen(files)):
                fileList.add_1(files[index])
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                if (level <= 0):
                    return fileList
                recursiveFileList = search_3_int_AbFile_boolean((((int(level - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), files[index], isRecursiveSearch)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                fileList.addAllList_1(recursiveFileList)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return fileList

