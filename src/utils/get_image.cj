package lena

func getImage(img: ImageElement): CommonImage {
  let c = Document().createElement("canvas")
  c.width = img.width
  c.height = img.height

  let ctx = c.getContext("2d")
  ctx.drawImage(img, 0, 0)

  return ctx.getImageData(0, 0, img.width, img.height)
}
