# Generated Code Do Not Modify
# package org.allbinary.logic.io
class_name AbFileInputStream
extends InputStream

const jinterfaces_AbFileInputStream = " "
const jclassname_AbFileInputStream = "org.allbinary.logic.io.AbFileInputStream"
var fileInputStream = null

func jfields_AbFileInputStream():
    return self

func jinit_AbFileInputStream_1(fileInputStream):
    super.jinit_InputStream_0()
    self.jfields_AbFileInputStream()
    self.fileInputStream = fileInputStream
    return self

func mark_1(readlimit):
    self.fileInputStream.mark_1(readlimit)
    if JThrowable.any_pending and JThrowable.pending != null: return

func markSupported_0():
    return self.fileInputStream.markSupported_0()

func reset_0():
    self.fileInputStream.reset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func available_0():
    return self.fileInputStream.available_0()

func close_0():
    self.fileInputStream.close_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getChannel_0():
    return self.fileInputStream.getChannel_0()

func read_0():
    return self.fileInputStream.read_0()

func read_1(b):
    return self.fileInputStream.read_1(b)

func read_3(buffer, offset, count):
    return self.fileInputStream.read_3(buffer, offset, count)

func skip_1(n):
    return self.fileInputStream.skip_1(n)

