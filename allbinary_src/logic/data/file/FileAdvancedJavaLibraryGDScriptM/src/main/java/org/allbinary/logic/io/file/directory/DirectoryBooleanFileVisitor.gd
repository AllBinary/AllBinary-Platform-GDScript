# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory
class_name DirectoryBooleanFileVisitor
extends JObject

const jinterfaces_DirectoryBooleanFileVisitor = " VisitorInterface "
const jclassname_DirectoryBooleanFileVisitor = "org.allbinary.logic.io.file.directory.DirectoryBooleanFileVisitor"

func jfields_DirectoryBooleanFileVisitor():
    return self

func jinit_DirectoryBooleanFileVisitor_0():
    super.jinit_JObject_0()
    self.jfields_DirectoryBooleanFileVisitor()
    pass
    return self

func visit_1_Object(anyType):
    return visit_1_AbFile(anyType)

func visit_1_AbFile(file):
    if file.isDirectory_0():
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return false

