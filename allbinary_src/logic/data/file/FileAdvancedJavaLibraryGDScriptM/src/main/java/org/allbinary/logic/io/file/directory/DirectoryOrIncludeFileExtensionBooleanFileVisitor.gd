# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory
class_name DirectoryOrIncludeFileExtensionBooleanFileVisitor
extends IncludeFileExtensionsBooleanFileVisitor

const jinterfaces_DirectoryOrIncludeFileExtensionBooleanFileVisitor = " "
const jclassname_DirectoryOrIncludeFileExtensionBooleanFileVisitor = "org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor"
var includesString = null

func jfields_DirectoryOrIncludeFileExtensionBooleanFileVisitor():
    return self

func jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_1(filterStringBasicArrayList):
    super.jinit_IncludeFileExtensionsBooleanFileVisitor_1(filterStringBasicArrayList)
    self.jfields_DirectoryOrIncludeFileExtensionBooleanFileVisitor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.includesString = null
    return self

func jinit_DirectoryOrIncludeFileExtensionBooleanFileVisitor_2(filterStringBasicArrayList, includesString):
    super.jinit_IncludeFileExtensionsBooleanFileVisitor_1(filterStringBasicArrayList)
    self.jfields_DirectoryOrIncludeFileExtensionBooleanFileVisitor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.includesString = includesString
    return self

func visit_1(file):
    if file.isDirectory_0():
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if ((self.includesString == null) or (J.s_indexOf_1(file.getAbsolutePath_0(), self.includesString) >= 0)):
        return super.visit_1(file)
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

