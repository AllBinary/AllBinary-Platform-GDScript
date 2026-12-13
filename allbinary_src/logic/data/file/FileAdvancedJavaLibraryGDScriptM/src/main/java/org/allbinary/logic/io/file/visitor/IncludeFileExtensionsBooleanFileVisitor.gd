# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.visitor
class_name IncludeFileExtensionsBooleanFileVisitor
extends BooleanFileVisitor

const jinterfaces_IncludeFileExtensionsBooleanFileVisitor = " "
const jclassname_IncludeFileExtensionsBooleanFileVisitor = "org.allbinary.logic.io.file.visitor.IncludeFileExtensionsBooleanFileVisitor"

func jfields_IncludeFileExtensionsBooleanFileVisitor():
    return self

func jinit_IncludeFileExtensionsBooleanFileVisitor_1(filterStringBasicArrayList):
    super.jinit_BooleanFileVisitor_1(filterStringBasicArrayList)
    self.jfields_IncludeFileExtensionsBooleanFileVisitor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func visit_1(file):
    if (getFilterStringBasicArrayList_0().size_0() == 0):
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return super.visit_1(file)

func visit_2(file, fileNameString):
    var fileNameAndExtension = file.getPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (J.s_length_0(fileNameAndExtension) > J.s_length_0(fileNameString)):
        var startIndex = (((int(J.s_length_0(fileNameAndExtension) - J.s_length_0(fileNameString)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var fileName = J.s_substring_1(fileNameAndExtension, startIndex)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (J.s_compareTo_1(fileName, fileNameString) == 0):
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return false

