# Generated Code Do Not Modify
# package org.allbinary.logic.io
class_name AbFileOutputStream
extends OutputStream

const jinterfaces_AbFileOutputStream = " "
const jclassname_AbFileOutputStream = "org.allbinary.logic.io.AbFileOutputStream"
var fileOutputStream = null

func jfields_AbFileOutputStream():
    return self

static func createFromAbFile_1(file):
    return AbFileOutputStream.new().jinit_AbFileOutputStream_1(FileOutputStream.new().jinit_FileOutputStream_1(AbFileNativeUtil.get_1(file)))

static func createFromAbFileAppend_2(file, append):
    return AbFileOutputStream.new().jinit_AbFileOutputStream_1(FileOutputStream.new().jinit_FileOutputStream_1(file.getPath_0()))

static func createFromFilePath_1(name):
    return AbFileOutputStream.new().jinit_AbFileOutputStream_1(FileOutputStream.new().jinit_FileOutputStream_1(name))

static func createFromFilePathAppend_2(name, append):
    return AbFileOutputStream.new().jinit_AbFileOutputStream_1(FileOutputStream.new().jinit_FileOutputStream_1(name))

func jinit_AbFileOutputStream_1(fileOutputStream):
    super.jinit_OutputStream_0()
    self.jfields_AbFileOutputStream()
    self.fileOutputStream = fileOutputStream
    return self

func close_0():
    self.fileOutputStream.close_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getChannel_0():
    return self.fileOutputStream.getChannel_0()

func write_1_byteArr(buffer):
    self.fileOutputStream.write_1(buffer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func write_3(buffer, offset, count):
    self.fileOutputStream.write_3(buffer, offset, count)
    if JThrowable.any_pending and JThrowable.pending != null: return

func write_1_int(b):
    self.fileOutputStream.write_1(b)
    if JThrowable.any_pending and JThrowable.pending != null: return

