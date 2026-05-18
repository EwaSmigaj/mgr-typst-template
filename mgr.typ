// mgr.typ - Template for WUST Master/Bachelor Thesis

// This template is a translation of LATEX template made by Adam Ratajczak for Wroclaw University of Technology (http://diablo.iiar.pwr.edu.pl/~ar/LaTeX/mgr.php)

#let mgr(
  title: "Tytuł Pracy",
  author: "Imię i Nazwisko",
  supervisor: "dr inż. Promotor",
  field: "Informatyka",
  specialization: "Inżynieria Systemów",
  keywords: "słowa kluczowe",
  lang: "en", // "pl" or "en"
  is_bachelor: false, // true for inżynierska
  abstract_pl: lorem(80),
  abstract_en: lorem(80),
  body,
) = {
  // 1. Setup Document Properties
  set document(title: title, author: author)
  set page(
    paper: "a4",
    margin: (left: 2.5cm, right: 2.5cm, top: 1.8cm, bottom: 2.5cm),
  )

  // 2. Localization
  let univ = if lang == "pl" { "Politechnika Wrocławska" } else {
    "Wrocław University of Science and Technology"
  }
  let fac = if lang == "pl" { "Wydział Informatyki i Telekomunikacji" } else {
    "Faculty of Information and Communication Technology"
  }
  let label_field = if lang == "pl" { "Kierunek:" } else { "Field of Study:" }
  let label_spec = if lang == "pl" { "Specjalność:" } else { "Specialization:" }
  let label_supervisor = if lang == "pl" { "Opiekun pracy" } else {
    "Supervisor"
  }
  let thesis_type = if is_bachelor {
    if lang == "pl" { "PRACA DYPLOMOWA\nINŻYNIERSKA" } else {
      "BACHELOR THESIS"
    }
  } else {
    if lang == "pl" { "PRACA DYPLOMOWA\nMAGISTERSKA" } else { "MASTER THESIS" }
  }

  // 3. Title Page
  set align(center)
  v(1cm)
  text(20pt, weight: "bold", univ)
  v(-0.5em)
  text(16pt, weight: "bold", fac)
  line(length: 100%, stroke: 0.5pt)

  v(1cm)
  grid(
    columns: (1fr, 3fr),
    align: (left, left),
    gutter: 1em,
    text(14pt, label_field), text(14pt, weight: "bold", field),
    text(14pt, label_spec), text(14pt, weight: "bold", specialization),
  )

  v(2cm)
  text(18pt, weight: "bold", thesis_type)

  v(3cm)
  text(18pt, weight: "bold", title)
  v(1cm)
  text(14pt, author)

  v(3cm)
  text(14pt, label_supervisor)
  v(0.5em)
  text(14pt, weight: "bold", supervisor)

  v(2cm)
  align(left, text(10pt, [#if lang == "pl" { "Słowa kluczowe: " } else {
      "Keywords: "
    } #keywords]))

  v(1fr)
  line(length: 100%, stroke: 0.5pt)
  text(12pt, [WROCŁAW #datetime.today().year()])

  pagebreak()

  // 4. Main Content Rules
  set align(left)
  set text(font: "New Computer Modern", size: 12pt) // Matches LaTeX 12pt
  set par(justify: true, first-line-indent: 12pt)
  set heading(numbering: "1.1.")

  // Custom Chapter-like behavior for Heading 1
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    v(2cm)
    it
    v(1cm)
  }

  // add page specifically for abstracts
  page(
    [
      #block(height: 50%)[
        #align(center)[
          #set par(justify: true)
          #if lang == "pl" [*Streszczenie*] else [*Abstract*] \
        ]
        #if lang == "pl" { abstract_pl } else { abstract_en }
      ]

      #block(height: 50%)[
        #align(center)[
          #set par(justify: true)
          #if lang == "pl" [*Abstract*] else [*Streszczenie*] \
        ]
        #if lang == "pl" { abstract_en } else { abstract_pl }
      ]
    ],
  )

  // add outline so it's included before the main contents but after abstracts
  outline()

  // 5. Main Content Rules
  set page(
    numbering: "1",
    number-align: center, // lub center, zależnie od preferencji
  )
  counter(page).update(2) // Resetuje licznik, by strona 1 była po spisie treści

  body
}
