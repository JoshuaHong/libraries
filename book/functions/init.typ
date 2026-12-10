// The init rules.

#import "utils/footer.typ": footer
#import "utils/header.typ": header
#import "utils/new-page.typ": newpage

#let init(
    it,
    title,
    author,
    width,
    height,
    font,
    size,
    columns,
    margins,
    header-odd,
    header-even,
    header-swap,
) = {
    set document(title: title, author: author)
    set page(
        width: width,
        height: height,
        numbering: "1",
        header: header(header-odd, header-even, header-swap),
        footer: footer(),
        columns: columns,
        margin: margins,
    )
    set text(font: font, size: size)
    set par(
        leading: 0.65em,
        spacing: 0.65em,
        justify: true,
        first-line-indent: (amount: 1em, all: false),
    )

    it
    newpage("odd")
}
