# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.filter
class_name VisitorFileFilter
extends JObject

const jinterfaces_VisitorFileFilter = " FileFilter "
const jclassname_VisitorFileFilter = "org.allbinary.logic.io.file.filter.VisitorFileFilter"
var booleanVisitorInterface = null

func jfields_VisitorFileFilter():
    return self

func jinit_VisitorFileFilter_1(booleanVisitorInterface):
    super.jinit_JObject_0()
    self.jfields_VisitorFileFilter()
    self.booleanVisitorInterface = booleanVisitorInterface
    return self

func accept_1_File(file):
    var abFile = FileWrapperUtil.wrapFile_1(file)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var isFileAcceptable = J.d_booleanValue_0((self.booleanVisitorInterface.visit_1(abFile)))
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return (isFileAcceptable or file.isDirectory_0())

func accept_1_AbFile(file):
    var isFileAcceptable = J.d_booleanValue_0((self.booleanVisitorInterface.visit_1(file)))
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return (isFileAcceptable or file.isDirectory_0())

