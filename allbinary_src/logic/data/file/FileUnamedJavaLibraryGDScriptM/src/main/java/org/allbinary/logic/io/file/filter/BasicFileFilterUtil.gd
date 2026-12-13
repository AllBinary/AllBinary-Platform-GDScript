# Generated Code Do Not Modify
# package org.allbinary.logic.io.file.filter
class_name BasicFileFilterUtil
extends JObject

const jinterfaces_BasicFileFilterUtil = " "
const jclassname_BasicFileFilterUtil = "org.allbinary.logic.io.file.filter.BasicFileFilterUtil"

func jfields_BasicFileFilterUtil():
    return self

func jinit_BasicFileFilterUtil_0():
    super.jinit_JObject_0()
    self.jfields_BasicFileFilterUtil()
    pass
    return self

static func getInstance_1(extension):
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    vector.add_1(extension)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var includeFileExtensionsBooleanFileVisitor = IncludeFileExtensionsBooleanFileVisitor.new().jinit_IncludeFileExtensionsBooleanFileVisitor_1(vector)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return VisitorFileFilter.new().jinit_VisitorFileFilter_1(includeFileExtensionsBooleanFileVisitor)

