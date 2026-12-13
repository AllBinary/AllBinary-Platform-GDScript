# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImagesRatioUtil
extends JObject

const jinterfaces_ImagesRatioUtil = " "
const jclassname_ImagesRatioUtil = "org.allbinary.media.image.ImagesRatioUtil"
var logUtil = null
var imageUtil = null
static var instance = null
static func jget_instance():
    jclinit_ImagesRatioUtil()
    return instance
static func jset_instance(value):
    jclinit_ImagesRatioUtil()
    instance = value
    return value

static var jclinitstate_ImagesRatioUtil = false
static func jclinit_ImagesRatioUtil():
    if jclinitstate_ImagesRatioUtil:
        return
    jclinitstate_ImagesRatioUtil = true
    instance = ImagesRatioUtil.new().jinit_ImagesRatioUtil_0()

func jfields_ImagesRatioUtil():
    self.logUtil = LogUtil.getInstance_0()
    self.imageUtil = ImageUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_ImagesRatioUtil()
    return ImagesRatioUtil.instance

func jinit_ImagesRatioUtil_0():
    jclinit_ImagesRatioUtil()
    super.jinit_JObject_0()
    self.jfields_ImagesRatioUtil()
    pass
    return self

func isEqual_2(bufferedImageArray, totalImages):
    var end = totalImages
    if (J.jlen(bufferedImageArray) < totalImages):
        end = J.jlen(bufferedImageArray)
    var ratio = ((float(float(bufferedImageArray[0].getWidth_0())) / bufferedImageArray[0].getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = 1
        while (index < end):
            if (ratio != ((float(float(bufferedImageArray[index].getWidth_0())) / bufferedImageArray[index].getHeight_0()))):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func getAverage_2(bufferedImageArray, totalImages):
    var ratio = 0.0
    var end = totalImages
    if (J.jlen(bufferedImageArray) < totalImages):
        end = J.jlen(bufferedImageArray)
    if true:
        var index = 0
        while (index < end):
            ratio = (ratio + ((float(float(bufferedImageArray[index].getWidth_0())) / bufferedImageArray[index].getHeight_0())))
            if JThrowable.any_pending and JThrowable.pending != null: return 0.0
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return 0.0
    return ((float(ratio) / float(end)))

func fudge_2(bufferedImage, ratio):
    var imageRatio = ((float(float(bufferedImage.getWidth_0())) / bufferedImage.getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var point = Point.new().jinit_Point_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var newHeight = bufferedImage.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var newWidth = bufferedImage.getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (ratio > imageRatio):
        newWidth = J.jd2i(((float(bufferedImage.getHeight_0()) * ratio)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        point.x = (((newWidth - bufferedImage.getWidth_0())) / 2)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    else:
        newHeight = J.jd2i(((float(float(bufferedImage.getWidth_0())) / ratio)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        point.y = (((newHeight - bufferedImage.getHeight_0())) / 2)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var commonLabels = CommonLabels.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs(commonLabels.WIDTH_LABEL) + J.jstr(bufferedImage.getWidth_0()))) + J.jstrs(" newWidth: "))) + J.jstr(newWidth))) + J.jstrs(commonLabels.HEIGHT_LABEL))) + J.jstr(bufferedImage.getHeight_0()))) + J.jstrs(" newHeight: "))) + J.jstr(newHeight))) + J.jstrs(" needed ratio: "))) + J.jdoublestr(((float(float(newWidth)) / float(newHeight))))), self, "fudge")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var newBufferedImage = self.imageUtil.create_2(newWidth, newHeight)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var g = newBufferedImage.createGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (point.x > 0):
        var firstColumnBufferedImage = bufferedImage.getSubimage_4(0, 0, 1, bufferedImage.getHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var lastColumnBufferedImage = bufferedImage.getSubimage_4((bufferedImage.getWidth_0() - 1), 0, 1, bufferedImage.getHeight_0())
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.putF_3("Draw some columns to fill in gap", self, "fudge")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < point.x):
                g.drawImage_4(firstColumnBufferedImage, index, 0, null)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                g.drawImage_4(lastColumnBufferedImage, (((int(newWidth - index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, null)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (point.y > 0):
        var firstRowBufferedImage = bufferedImage.getSubimage_4(0, 0, bufferedImage.getWidth_0(), 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var lastRowBufferedImage = bufferedImage.getSubimage_4(0, (bufferedImage.getHeight_0() - 1), bufferedImage.getWidth_0(), 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        self.logUtil.putF_3("Draw some rows to fill in gap", self, "fudge")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if true:
            var index = 0
            while (index < point.y):
                g.drawImage_4(firstRowBufferedImage, 0, index, null)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                g.drawImage_4(lastRowBufferedImage, 0, (((int(newHeight - index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), null)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    g.drawImage_6(bufferedImage, point.x, point.y, bufferedImage.getWidth_0(), bufferedImage.getHeight_0(), null)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newBufferedImage

func fudge_3(bufferedImageArray, totalImages, ratio):
    var end = totalImages
    if (J.jlen(bufferedImageArray) < totalImages):
        end = J.jlen(bufferedImageArray)
    var fudgedBufferedImageArray = J.jnewarray(end, null)
    if true:
        var index = 0
        while (index < end):
            fudgedBufferedImageArray[index] = fudge_2(bufferedImageArray[index], ratio)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return fudgedBufferedImageArray

