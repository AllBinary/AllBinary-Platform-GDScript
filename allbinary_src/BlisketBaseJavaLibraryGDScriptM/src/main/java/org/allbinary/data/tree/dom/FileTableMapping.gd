# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name FileTableMapping
extends JObject

const jinterfaces_FileTableMapping = " TableMappingInterface "
const jclassname_FileTableMapping = "org.allbinary.data.tree.dom.FileTableMapping"
var file = null

func jfields_FileTableMapping():
    return self

func jinit_FileTableMapping_1(file):
    super.jinit_JObject_0()
    self.jfields_FileTableMapping()
    self.file = file
    return self

func getKey_0():
    return self.file.getPath_0()

func toVector_0():
    var filePropertyVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyVector.add_1(self.file.getAbsolutePath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyVector.add_1(self.file.getCanonicalPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyVector.add_1(self.file.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyVector.add_1(self.file.getParent_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyVector.add_1(self.file.getPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return filePropertyVector

func toHashMap_0():
    var filePropertyHashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pathData = AbPathData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pathUtil = PathUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var rootFileName = pathData.getNameFromPath_1(pathUtil.getWithoutExtension_1(self.file.getPath_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var fileData = FileData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyHashMap.put_2(fileData.ROOT_NAME, rootFileName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyHashMap.put_2(fileData.ISFILE, J.d_toString_0(Boolean.valueOf_1(self.file.isFile_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyHashMap.put_2(fileData.ISDIRECTORY, J.d_toString_0(Boolean.valueOf_1(self.file.isDirectory_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyHashMap.put_2(fileData.ISHIDDEN, J.d_toString_0(Boolean.valueOf_1(self.file.isHidden_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyHashMap.put_2(fileData.ISABSOLUTE, J.d_toString_0(Boolean.valueOf_1(self.file.isAbsolute_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyHashMap.put_2(fileData.ABSOLUTE_PATH, self.file.getAbsolutePath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyHashMap.put_2(fileData.CANONICAL_PATH, self.file.getCanonicalPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyHashMap.put_2(fileData.NAME, self.file.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyHashMap.put_2(fileData.PARENT, self.file.getParent_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    filePropertyHashMap.put_2(fileData.PATH, self.file.getPath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return filePropertyHashMap

