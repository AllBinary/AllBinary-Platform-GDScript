# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
class_name LogoImageFileUtil
extends JObject

const jinterfaces_LogoImageFileUtil = " "
const jclassname_LogoImageFileUtil = "org.allbinary.logic.visual.transform.template.customizer.widgets.logo.LogoImageFileUtil"
var directory = null
var fileName = null
var imageFileAbPath = null

func jfields_LogoImageFileUtil():
    self.directory = Directory.getInstance_0()
    return self

func jinit_LogoImageFileUtil_2(imageAbPath, imageFile):
    super.jinit_JObject_0()
    self.jfields_LogoImageFileUtil()
    self.fileName = imageFile
    self.imageFileAbPath = imageAbPath
    return self

func saveFiles_1(fileItem):
    if (self.fileName == null):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Image File Name Was Null"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not self.directory.create_1(self.imageFileAbPath)):
        JThrowable.jraise(Exception.new().jinit_Exception_1("Unable to save file to non creatable directory"))
        return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var originalImageFile = AbFile.createAbFile_1((J.jstrs(J.d_toString_0(self.imageFileAbPath)) + J.jstrs(self.fileName)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    originalImageFile.createNewFile_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    FileUtil.getInstance_0().write_2(ByteArrayInputStream.new().jinit_ByteArrayInputStream_1(fileItem.get_0()), originalImageFile)
    if JThrowable.any_pending and JThrowable.pending != null: return

