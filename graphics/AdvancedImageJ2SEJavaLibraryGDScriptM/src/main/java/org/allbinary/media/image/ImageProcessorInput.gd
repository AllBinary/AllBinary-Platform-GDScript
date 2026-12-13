# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageProcessorInput
extends JObject

const jinterfaces_ImageProcessorInput = " "
const jclassname_ImageProcessorInput = "org.allbinary.media.image.ImageProcessorInput"
var bufferedImageArray = null
var files = null

func jfields_ImageProcessorInput():
    return self

func jinit_ImageProcessorInput_2(files, bufferedImageArray):
    super.jinit_JObject_0()
    self.jfields_ImageProcessorInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.bufferedImageArray = bufferedImageArray
    self.files = files
    return self

func getBufferedImageArray_0():
    return self.bufferedImageArray

func getFiles_0():
    return self.files

