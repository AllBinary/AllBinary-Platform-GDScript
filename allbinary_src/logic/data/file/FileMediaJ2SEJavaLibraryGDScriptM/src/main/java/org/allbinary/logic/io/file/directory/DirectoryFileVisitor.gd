# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.directory
class_name DirectoryFileVisitor
extends JObject

const jinterfaces_DirectoryFileVisitor = " VisitorInterface FileFilter "
const jclassname_DirectoryFileVisitor = "org.allbinary.logic.io.file.directory.DirectoryFileVisitor"

func jfields_DirectoryFileVisitor():
    return self

func jinit_DirectoryFileVisitor_0():
    super.jinit_JObject_0()
    self.jfields_DirectoryFileVisitor()
    pass
    return self

func accept_1(arg0):
    return J.d_booleanValue_0((visit_1(arg0)))

func visit_1(anyType):
    var file = anyType
    var index = 1
    var aFile = [file.getParentFile_0()]
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        aFile[0] = aFile[0].getParentFile_0()
        if not (((aFile[0]) != null)): break
        index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (file.isDirectory_0() and (index < 5)):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return false

