// The header formatting.

#import "spacing.typ": chapter-spacing
#import "spacing.typ": get-margins

#let is-heading-on-top() = {
    let current-page = here().page()
    let headings = query(
        selector(label("chapter")).or(label("subtitle")),
    ).filter(heading => heading.location().page() == current-page)
    headings.any(heading => (
        (page.height == auto or page.width == auto)
            or heading.location().position().y
                <= chapter-spacing(page) + get-margins(page).top
    ))
}

#let get-heading() = {
    let headings = query(
        selector(label("chapter")).or(label("part")).before(here()),
    )
    if headings.len() == 0 {
        return document.author.join(", ")
    }
    headings.last().body
}

#let header(header-odd, header-even, header-swap) = context {
    if is-heading-on-top() {
        return
    }

    if calc.odd(here().page() + if header-swap { 1 } else { 0 }) {
        if header-odd != auto {
            header-odd
        } else {
            align(center, smallcaps(lower(get-heading())))
        }
    } else {
        if header-even != auto {
            header-even
        } else {
            align(center, smallcaps(lower(document.title)))
        }
    }
}
