# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageJ2SERotationUtil
extends JObject

const jinterfaces_ImageJ2SERotationUtil = " "
const jclassname_ImageJ2SERotationUtil = "org.allbinary.media.image.ImageJ2SERotationUtil"
var imageUtil = null
var imageJ2SEUtil = null
var TWO_PIE = 0.0
static var instance = null
static func jget_instance():
    jclinit_ImageJ2SERotationUtil()
    return instance
static func jset_instance(value):
    jclinit_ImageJ2SERotationUtil()
    instance = value
    return value

static var jclinitstate_ImageJ2SERotationUtil = false
static func jclinit_ImageJ2SERotationUtil():
    if jclinitstate_ImageJ2SERotationUtil:
        return
    jclinitstate_ImageJ2SERotationUtil = true
    instance = ImageJ2SERotationUtil.new().jinit_ImageJ2SERotationUtil_0()

func jfields_ImageJ2SERotationUtil():
    self.imageUtil = ImageUtil.getInstance_0()
    self.imageJ2SEUtil = ImageJ2SEUtil.getInstance_0()
    self.TWO_PIE = (2 * Math.PI_)
    return self

static func getInstance_0():
    jclinit_ImageJ2SERotationUtil()
    return ImageJ2SERotationUtil.instance

func jinit_ImageJ2SERotationUtil_0():
    jclinit_ImageJ2SERotationUtil()
    super.jinit_JObject_0()
    self.jfields_ImageJ2SERotationUtil()
    pass
    return self

func getRotatedImage_2(bufferedImage, totalAngle):
    return getRotatedImageRadians_2(bufferedImage, (float((self.TWO_PIE * float(totalAngle))) / 360.0))

func getRotatedImageRadians_2(bufferedImage, radians):
    var newBufferedImage = self.imageUtil.create_2(bufferedImage.getWidth_1(null), bufferedImage.getHeight_1(null))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return drawRotatedImageRadians_4(bufferedImage, newBufferedImage, newBufferedImage.createGraphics_0(), radians)

func drawRotatedImageRadians_4(bufferedImage, newBufferedImage, g, radians):
    g.rotate_3(radians, (newBufferedImage.getWidth_1(null) / 2), (newBufferedImage.getHeight_1(null) / 2))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    g.drawImage_6(bufferedImage, 0, 0, bufferedImage.getWidth_1(null), bufferedImage.getHeight_1(null), null)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    g.dispose_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newBufferedImage

func rotateImage_3(bufferedImage, newBufferedImage, totalAngle):
    var g = newBufferedImage.createGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    g.setBackground_1(self.imageJ2SEUtil.TRANSPARENT_COLOR)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    g.clearRect_4(0, 0, newBufferedImage.getWidth_0(), newBufferedImage.getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return drawRotatedImageRadians_4(bufferedImage, newBufferedImage, g, (float((self.TWO_PIE * float(totalAngle))) / 360.0))

func createRotatedImage_3(bufferedImage, newBufferedImage, totalAngle):
    var g = newBufferedImage.createGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return drawRotatedImageRadians_4(bufferedImage, newBufferedImage, g, (float((self.TWO_PIE * float(totalAngle))) / 360.0))

func getRotatedImages_3(bufferedImage, numberOfFrames, totalAngle):
    var bufferedImageArray = J.jnewarray(numberOfFrames, null)
    var arc = (float(((self.TWO_PIE) * float(totalAngle))) / 360.0)
    var size = J.jlen(bufferedImageArray)
    if true:
        var index = 0
        while (index < size):
            var radians = (((float(arc) / float(size))) * float(index))
            bufferedImageArray[index] = getRotatedImageRadians_2(bufferedImage, radians)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bufferedImageArray

func createSpriteImage_1(bufferedImageArray):
    var columns = 9
    var rows = 0
    var size = J.jlen(bufferedImageArray)
    if (size < columns):
        columns = size
    rows = (J.jdiv(size, columns))
    if (J.jrem(size, columns) != 0):
        rows = J.jint(rows + 1)
    var firstBufferedImage = bufferedImageArray[0]
    var bufferedImage = self.imageUtil.create_2((firstBufferedImage.getWidth_1(null) * columns), (firstBufferedImage.getHeight_1(null) * rows))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var g = bufferedImage.createGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var columnIndex = 0
    var rowIndex = 0
    var nextBufferedImage = null
    if true:
        var index = 0
        while (index < size):
            if ((J.jdiv(index, 9) != 0) and (J.jrem(index, 9) == 0)):
                rowIndex = J.jint(rowIndex + 1)
                columnIndex = 0
            nextBufferedImage = bufferedImageArray[index]
            g.drawImage_6(nextBufferedImage, (nextBufferedImage.getWidth_1(null) * columnIndex), (nextBufferedImage.getHeight_1(null) * rowIndex), nextBufferedImage.getWidth_1(null), nextBufferedImage.getHeight_1(null), null)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            columnIndex = J.jint(columnIndex + 1)
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    g.dispose_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bufferedImage

