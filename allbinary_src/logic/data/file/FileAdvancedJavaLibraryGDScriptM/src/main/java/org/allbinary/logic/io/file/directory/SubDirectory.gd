# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory
class_name SubDirectory
extends JObject

const jinterfaces_SubDirectory = " "
const jclassname_SubDirectory = "org.allbinary.logic.io.file.directory.SubDirectory"
var directory = null
static var instance = null
static func jget_instance():
    jclinit_SubDirectory()
    return instance
static func jset_instance(value):
    jclinit_SubDirectory()
    instance = value
    return value

static var jclinitstate_SubDirectory = false
static func jclinit_SubDirectory():
    if jclinitstate_SubDirectory:
        return
    jclinitstate_SubDirectory = true
    instance = SubDirectory.new().jinit_SubDirectory_0()

func jfields_SubDirectory():
    self.directory = Directory.getInstance_0()
    return self

static func getInstance_0():
    jclinit_SubDirectory()
    return SubDirectory.instance

func jinit_SubDirectory_0():
    jclinit_SubDirectory()
    super.jinit_JObject_0()
    self.jfields_SubDirectory()
    pass
    return self

func search_2_FileFilter_AbFile(fileFilter, file):
    return self.directory.search_3(fileFilter, file, true)

func search_1(file):
    return self.directory.search_2(file, true)

func search_2_String_AbFile(searchValue, file):
    return self.directory.search_3(searchValue, file, true)

func search_2_int_AbFile(level, file):
    return self.directory.search_3(level, file, true)

static func toString_1(files):
    jclinit_SubDirectory()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var NEW_LINE = CommonSeps.getInstance_0().NEW_LINE
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = files.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var file = files.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(file.getPath_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(NEW_LINE)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

