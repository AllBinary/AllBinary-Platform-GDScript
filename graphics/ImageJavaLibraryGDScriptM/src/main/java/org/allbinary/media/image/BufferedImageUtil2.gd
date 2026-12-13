# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name BufferedImageUtil2
extends JObject

const jinterfaces_BufferedImageUtil2 = " "
const jclassname_BufferedImageUtil2 = "org.allbinary.media.image.BufferedImageUtil2"
var imageUtil = null
static var instance = null
static func jget_instance():
    jclinit_BufferedImageUtil2()
    return instance
static func jset_instance(value):
    jclinit_BufferedImageUtil2()
    instance = value
    return value

static var jclinitstate_BufferedImageUtil2 = false
static func jclinit_BufferedImageUtil2():
    if jclinitstate_BufferedImageUtil2:
        return
    jclinitstate_BufferedImageUtil2 = true
    instance = BufferedImageUtil2.new().jinit_BufferedImageUtil2_0()

func jfields_BufferedImageUtil2():
    self.imageUtil = ImageUtil.getInstance_0()
    return self

func jinit_BufferedImageUtil2_0():
    jclinit_BufferedImageUtil2()
    super.jinit_JObject_0()
    self.jfields_BufferedImageUtil2()
    return self

static func getInstance_0():
    jclinit_BufferedImageUtil2()
    return BufferedImageUtil2.instance

func createSpriteImage_1(bufferedImageArray):
    var columns = J.jlen(bufferedImageArray)
    var max = columns
    var rows = 0
    if (J.jlen(bufferedImageArray) < columns):
        columns = J.jlen(bufferedImageArray)
    rows = (J.jdiv(J.jlen(bufferedImageArray), columns))
    if (J.jrem(J.jlen(bufferedImageArray), columns) != 0):
        rows = J.jint(rows + 1)
    var bufferedImage = self.imageUtil.create_2((bufferedImageArray[0].getWidth_1(null) * columns), (bufferedImageArray[0].getHeight_1(null) * rows))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var g = bufferedImage.createGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var columnIndex = 0
    var rowIndex = 0
    if true:
        var index = 0
        while (index < J.jlen(bufferedImageArray)):
            if ((J.jdiv(index, max) != 0) and (J.jrem(index, max) == 0)):
                rowIndex = J.jint(rowIndex + 1)
                columnIndex = 0
            g.drawImage_6(bufferedImageArray[index], (bufferedImageArray[index].getWidth_1(null) * columnIndex), (bufferedImageArray[index].getHeight_1(null) * rowIndex), bufferedImageArray[index].getWidth_1(null), bufferedImageArray[index].getHeight_1(null), null)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            columnIndex = J.jint(columnIndex + 1)
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    g.dispose_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bufferedImage

