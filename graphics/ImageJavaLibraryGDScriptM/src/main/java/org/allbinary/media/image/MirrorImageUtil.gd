# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name MirrorImageUtil
extends JObject

const jinterfaces_MirrorImageUtil = " "
const jclassname_MirrorImageUtil = "org.allbinary.media.image.MirrorImageUtil"
var logUtil = null
var imageUtil = null
static var instance = null
static func jget_instance():
    jclinit_MirrorImageUtil()
    return instance
static func jset_instance(value):
    jclinit_MirrorImageUtil()
    instance = value
    return value

static var jclinitstate_MirrorImageUtil = false
static func jclinit_MirrorImageUtil():
    if jclinitstate_MirrorImageUtil:
        return
    jclinitstate_MirrorImageUtil = true
    instance = MirrorImageUtil.new().jinit_MirrorImageUtil_0()

func jfields_MirrorImageUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.imageUtil = ImageUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_MirrorImageUtil()
    return MirrorImageUtil.instance

func jinit_MirrorImageUtil_0():
    jclinit_MirrorImageUtil()
    super.jinit_JObject_0()
    self.jfields_MirrorImageUtil()
    pass
    return self

func getImage_3(bufferedImage, verticle, horizontal):
    self.logUtil.putF_3("Starting", self, "getImage")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var newBufferedImage = self.imageUtil.create_2(bufferedImage.getWidth_1(null), bufferedImage.getHeight_1(null))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var g = newBufferedImage.createGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if verticle:
        var tx = AffineTransform.getScaleInstance_2(1, (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        tx.translate_2(0, (-bufferedImage.getHeight_1(null)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var op = AffineTransformOp.new().jinit_AffineTransformOp_2(tx, AffineTransformOp.TYPE_NEAREST_NEIGHBOR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        bufferedImage = op.filter_2(bufferedImage, null)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if horizontal:
        var tx = AffineTransform.getScaleInstance_2((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        tx.translate_2((-bufferedImage.getWidth_1(null)), 0)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var op = AffineTransformOp.new().jinit_AffineTransformOp_2(tx, AffineTransformOp.TYPE_NEAREST_NEIGHBOR)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        bufferedImage = op.filter_2(bufferedImage, null)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    g.drawImage_6(bufferedImage, 0, 0, bufferedImage.getWidth_1(null), bufferedImage.getHeight_1(null), null)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    g.dispose_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newBufferedImage

func getImages_3(bufferedImage, verticle, horizontal):
    var width = bufferedImage.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var height = bufferedImage.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var cellHeight = height
    var cellWidth = height
    var numberOfFramesPerOrientation = J.jdiv(width, cellWidth)
    var numberOfFrames = numberOfFramesPerOrientation
    if verticle:
        numberOfFrames = (((int(numberOfFrames * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if horizontal:
        numberOfFrames = (((int(numberOfFrames * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs("numberOfFramesPerOrientation: ") + J.jstr(numberOfFramesPerOrientation))) + J.jstrs(" numberOfFrames: "))) + J.jstr(numberOfFrames)), self, "getImages")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var bufferedImageArray = J.jnewarray(numberOfFrames, null)
    var y = 0
    if true:
        var index = 0
        while (index < numberOfFramesPerOrientation):
            var x = (((int(index * cellWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            bufferedImageArray[index] = bufferedImage.getSubimage_4(x, y, cellWidth, cellHeight)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < numberOfFramesPerOrientation):
            bufferedImageArray[(((int(index + numberOfFramesPerOrientation) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)] = getImage_3(bufferedImageArray[index], verticle, horizontal)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bufferedImageArray

