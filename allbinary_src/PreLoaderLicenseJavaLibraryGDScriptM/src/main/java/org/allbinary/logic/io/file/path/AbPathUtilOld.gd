# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.path
class_name AbPathUtilOld
extends JObject

const jinterfaces_AbPathUtilOld = " "
const jclassname_AbPathUtilOld = "org.allbinary.logic.io.file.path.AbPathUtilOld"
var logUtil = null
var abPathData = null
var filePathData = null
static var instance = null
static func jget_instance():
    jclinit_AbPathUtilOld()
    return instance
static func jset_instance(value):
    jclinit_AbPathUtilOld()
    instance = value
    return value
static var MIN = 4
static func jget_MIN():
    jclinit_AbPathUtilOld()
    return MIN
static func jset_MIN(value):
    jclinit_AbPathUtilOld()
    MIN = value
    return value

static var jclinitstate_AbPathUtilOld = false
static func jclinit_AbPathUtilOld():
    if jclinitstate_AbPathUtilOld:
        return
    jclinitstate_AbPathUtilOld = true
    instance = AbPathUtilOld.new().jinit_AbPathUtilOld_0()

func jfields_AbPathUtilOld():
    self.logUtil = LogUtil.getInstance_0()
    self.abPathData = AbPathData.getInstance_0()
    self.filePathData = FilePathData.getInstance_0()
    return self

static func getInstance_0():
    jclinit_AbPathUtilOld()
    return AbPathUtilOld.instance

func jinit_AbPathUtilOld_0():
    jclinit_AbPathUtilOld()
    super.jinit_JObject_0()
    self.jfields_AbPathUtilOld()
    pass
    return self

func getExtension_1_AbFilePath(abFilePath):
    return getExtension_1_String(J.d_toString_0(abFilePath))

func getExtension_1_AbPath(abPath):
    return getExtension_1_String(J.d_toString_0(abPath))

func getExtension_1_String(filePath):
    if (J.s_length_0(filePath) < AbPathUtilOld.MIN):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Could not be a file path since its less that 4 characters"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var beginIndex = (((int(J.s_length_0(filePath) - AbPathUtilOld.MIN) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var extension = J.s_substring_1(filePath, (((int(beginIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("FileExtension: ") + J.jstrs(extension)), self, "getExtension()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return extension

func getWithoutExtension_1_AbFilePath(abFilePath):
    return getWithoutExtension_1_String(J.d_toString_0(abFilePath))

func getWithoutExtension_1_AbPath(abPath):
    return getWithoutExtension_1_String(J.d_toString_0(abPath))

func getWithoutExtension_1_String(filePath):
    if (J.s_length_0(filePath) < AbPathUtilOld.MIN):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Could not be a file path since its less that 4 characters"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var endIndex = (((int(J.s_length_0(filePath) - AbPathUtilOld.MIN) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pathWithoutExtension = J.s_substring_2(filePath, 0, endIndex)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("FileWithoutExtension: ") + J.jstrs(pathWithoutExtension)), self, "getWithoutExtension()")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return pathWithoutExtension

func isValid_1(path):
    if isValidStart_1(path):
        if isValidEnd_1(path):
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func isValidStart_1(path):
    if (J.s_charAt_1(path, 0) == self.abPathData.SEPARATORCHAR):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isValidEnd_1(path):
    if StringValidationUtil.getInstance_0().isEmpty_1(path):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (J.s_charAt_1(path, (((int(J.s_length_0(path) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) == self.abPathData.SEPARATORCHAR):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func adjustStart_1(path):
    if (not isValidStart_1(path)):
        path = (J.jstrs(self.abPathData.SEPARATOR) + J.jstrs(path))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return path

func adjustEnd_1(path):
    if (not isValidEnd_1(path)):
        path = (J.jstrs(path) + J.jstrs(self.abPathData.SEPARATOR))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return path

func adjust_1(path):
    if StringValidationUtil.getInstance_0().isEmpty_1(path):
        return self.abPathData.SEPARATOR
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (J.s_indexOf_1(path, "\\") >= 0):
        path = J.s_replace_2(path, 92, self.abPathData.SEPARATORCHAR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return path

func getNameFromPath_1(categoryPath):
    var endIndex = J.s_lastIndexOf_1(categoryPath, self.abPathData.SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (endIndex < 0):
        endIndex = J.s_lastIndexOf_1(categoryPath, self.filePathData.SEPARATORCHAR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (endIndex < 0):
        return categoryPath
    if (J.s_length_0(categoryPath) == (((int(endIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        var categoryName = J.s_substring_2(categoryPath, 0, endIndex)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return getNameFromPath_1(categoryName)
    else:
        var categoryName = J.s_substring_1(categoryPath, (((int(endIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return categoryName
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func removeNameFromPath_1(categoryPath):
    var endIndex = J.s_lastIndexOf_1(categoryPath, self.abPathData.SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (endIndex < 0):
        endIndex = J.s_lastIndexOf_1(categoryPath, self.filePathData.SEPARATORCHAR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (endIndex < 0):
        return AbPath.createAbPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (J.s_length_0(categoryPath) == (((int(endIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        return removeNameFromPath_1(J.s_substring_2(categoryPath, 0, (((int(endIndex - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    else:
        var categoryName = J.s_substring_2(categoryPath, 0, endIndex)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return AbPath.new().jinit_AbPath_2(categoryName, StringUtil.getInstance_0().EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

