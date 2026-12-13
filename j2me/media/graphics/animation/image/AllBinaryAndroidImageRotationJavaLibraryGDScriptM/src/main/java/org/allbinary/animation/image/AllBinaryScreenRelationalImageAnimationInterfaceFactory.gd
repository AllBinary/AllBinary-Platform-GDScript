# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name AllBinaryScreenRelationalImageAnimationInterfaceFactory
extends BaseImageAnimationFactory

const jinterfaces_AllBinaryScreenRelationalImageAnimationInterfaceFactory = " "
const jclassname_AllBinaryScreenRelationalImageAnimationInterfaceFactory = "org.allbinary.animation.image.AllBinaryScreenRelationalImageAnimationInterfaceFactory"
var lastImage = null

func jfields_AllBinaryScreenRelationalImageAnimationInterfaceFactory():
    self.lastImage = NullImage.jget_NULL_IMAGE()
    return self

func jinit_AllBinaryScreenRelationalImageAnimationInterfaceFactory_2(image, animationBehaviorFactory):
    super.jinit_BaseImageAnimationFactory_7(image, PrimitiveIntUtil.getArrayInstance_0(), 0, 0, 0, 0, animationBehaviorFactory)
    self.jfields_AllBinaryScreenRelationalImageAnimationInterfaceFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if not J.jsame(self.lastImage, NullImage.jget_NULL_IMAGE()):
        var androidImageInterface = self.lastImage
        androidImageInterface.getBitmap_0().recycle_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var scale = ScreenRelationalUtil.getInstance_0().getScaleImage_1(image)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.lastImage = ImageScaleUtil.getInstance_0().createImage_5(GameFeatureImageCacheFactory.getInstance_0(), getImage_0(), scale, scale, false)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getInstance_1(instanceId):
    return ImageAnimation.new().jinit_ImageAnimation_2(self.lastImage, self.animationBehaviorFactory.getOrCreateInstance_0())

