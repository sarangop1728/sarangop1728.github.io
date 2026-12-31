;;; papers.el --- Publication list shared by index.org and the CV  -*- lexical-binding: t; -*-
;;
;; Loaded by the babel blocks in index.org (-> `sap/papers-html') and in
;; documents/Santiago_Arango_Pineros_CV.org (-> `sap/papers-org').  After
;; editing, re-export both pages.

;; ---------------------------------------------------------------------------
;; Publication list. To add a paper, prepend one entry to `sap/papers' below.
;;
;;   :title    string (required). Math goes in \\(...\\) -- doubled, because
;;             the elisp reader eats a single backslash before "(".
;;   :authors  list of ("Name" . "url"), or a bare "Name" for no homepage.
;;             Omit for solo papers.
;;   :venue    (:prefix "To appear in" :name "..." :url "..."
;;              :volume "..." :year "..." :number "..." :pages "...")
;;             Omit entirely for a preprint. :url omitted => name is not a link.
;;   :links    list of (pdf . URL) (doi . URL) (code . URL)
;;                     (arxiv . "2504.07750")  <- bare id, URL is built
;;                     (mr . "4927618")        <- bare id, URL is built
;;                     (extra "Label" "url" "css-class")
;;             Rendered in the order: pdf, doi, mr, arxiv, code, extra.
;;   :image    (:src "images/x.png" :alt "..." :href "...")  :href defaults to :src
;;
;; Tags, drawn by papers.css (web) and the CV's LaTeX header (PDF).  The last
;; two use the categories of
;; https://hexagonmath.org:
;;   :status      preprint | submitted | accepted   (accepted covers published)
;;             Omit it to get accepted for a paper with a :venue, else preprint.
;;   :text        human | mix | ai      (origin of the text)
;;   :understood  all | some | none     (parts checked and understood by a human)
;;             Papers with :text ai get their own group and the numbers A1, A2,
;;             ..., so they do not count as articles.
;;   :hexagon  "2611.00231v1"  <- bare id, URL is built
;;   :note     string, a sentence printed under the tag.
;;   :cv-only  t keeps the entry off the home page.
;; ---------------------------------------------------------------------------
(defconst sap/papers
  '((:title "Rational points on the non-split Cartan modular curve of level \\(121\\)"
    :authors (("Filip Najman" . "https://hexagonmath.org/users/user_5a9fe613-0b95-4303-8ab1-4d7b5862f448")
              ("David Zureick-Brown" . "https://dmzb.github.io/"))
    :hexagon "2611.00231v1"
    :links ((code . "https://github.com/F-Najman/Xns-121-"))
    :text ai :understood some
    :note "I have not read this work. A human version, with Najman and Zureick-Brown, is in progress.")

    (:title "Counting solutions to Euclidean Fermat equations"
    :authors (("Niven Achenjang" . "https://people.math.harvard.edu/~achenjang/")
              ("Sameera Vemulapalli" . "https://sites.google.com/view/sameeravemulapalli/home"))
    :status submitted :text human :understood all
    :links ((arxiv . "2611.31699")) 
    :image (:src "images/thumbs/intro-torsion.png" :href "images/intro-torsion.png"
            :alt "Translation by a torsion point on a Euclidean Fermat curve"))

    (:title "\\(7\\)-adic Galois representations of elliptic curves over the rationals via Kummer descent"
    :authors (("David Zureick-Brown" . "https://dmzb.github.io/"))
    :status submitted :text mix :understood all
    :links ((arxiv . "2610.06521")
            (extra "html" "https://sarangop1728.github.io/7-adic-settlers-of-cartan/" "code")
            (extra "code" "https://github.com/sarangop1728/7-adic-settlers-of-cartan" "code"))
    :image (:src "images/thumbs/7-adic-settlers-of-cartan.svg" :href "images/7-adic-settlers-of-cartan.jpg"
            :alt "7-adic Settlers of Catan"))

    (:title "Appendix to: On \\(p\\)-adic solubility of \\(Ax^{\\ell} + By^{m} + Cz^{n} = 0\\)"
            :authors (("Christopher Keyes" . "https://c-keyes.github.io/")
                      ("Andrew Kobin" . "https://www.andrewkobin.com/"))
            :status submitted :text human :understood all
            :links ((arxiv . "2608.18525"))
            :image (:src "images/thumbs/fermat-stack.png" :href "images/fermat-stack.png"
			 :alt "A geometric fiber of the Fermat stack"))

    (:title "Counting number fields of fixed degree by their smallest defining polynomial"
            :authors (("Fabian Gundlach" . "https://fabiangundlach.org")
                      ("Robert J. Lemke Oliver" . "https://lemkeoliver.github.io")
                      ("Kevin J. McGown" . "https://kmcgown.yourweb.csuchico.edu")
                      ("Will Sawin" . "https://williamsawin.com")
                      ("Allechar Serrano López" . "https://www.allechar.org")
                      ("Arul Shankar" . "https://www.math.utoronto.ca/ashankar/")
                      ("Ila Varma" . "https://www.math.utoronto.ca/~ila/"))
            :status submitted :text human :understood all
            :links ((arxiv . "2602.06943"))
            :image (:src "images/thumbs/flows.png" :alt "Geodesic and horocycle flows"
			 :href "images/flows.pdf"))

    (:title "Counting primitive integral solutions to spherical generalized Fermat equations"
            :venue (:name "Canadian Mathematical Bulletin" :url "https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/counting-primitive-integral-solutions-to-spherical-generalized-fermat-equations/950F947E094297C8BFD4C50E78014050" :volume "FirstView" :year "2026")
            :text human :understood all
            :links ((arxiv . "2508.13093")
                    (extra "Magma experiment" "misc/computations.html" "code"))
            :image (:src "images/thumbs/UZ_50.png" :href "images/UZ_50.png" :alt "Fermat triples"))

    (:title "Fermat descent"
            :status submitted :text human :understood all
            :links ((pdf . "https://www.dropbox.com/scl/fi/ofd830zhdhxpr1wqqmubw/main.pdf?rlkey=8t1grppugzbnnx74lmskz86zq&dl=0")
                    (arxiv . "2508.13059"))
            :image (:src "images/thumbs/belyi-fiber.png" :href "images/belyi-fiber.png" :alt "Belyi fiber"))

    (:title "Galois groups of simple abelian varieties over finite fields and exceptional Tate classes"
            :authors (("Sam Frengley" . "https://samfrengley.github.io")
                      ("Sameera Vemulapalli" . "https://sites.google.com/view/sameeravemulapalli/home"))
            :status submitted :text human :understood all
            :links ((arxiv . "2505.09589")
                    (code . "https://github.com/SamFrengley/exceptional-tate-classes"))
            :image (:src "images/thumbs/np.png" :href "images/np.png" :alt "Newton polygon"))

    (:title "Counting 5-isogenies of elliptic curves over the rationals"
            :authors (("Changho Han" . "https://sites.google.com/view/changho-han/")
                      ("Oana Padurariu" . "https://sites.google.com/view/oanapadurariu/home")
                      ("Sun Woo Park" . "https://sites.google.com/wisc.edu/spark483"))
            :venue (:name "Journal of the London Mathematical Society"
			  :url "https://londmathsoc.onlinelibrary.wiley.com/doi/10.1112/jlms.70572"
			  :volume "113" :year "2026" :number "5" :pages "e70572")
            :text human :understood all
            :links ((doi . "https://londmathsoc.onlinelibrary.wiley.com/doi/10.1112/jlms.70572")
                    (arxiv . "2504.07750")
                    (code . "https://github.com/sarangop1728/counting-5-isogenies"))
            :image (:src "images/thumbs/bowtie.jpg" :href "images/bowtie.jpeg" :alt "Bowtie"))

    (:title "Bounds for the relative class number problem for function fields"
            :authors (("María Chara" . "https://sites.google.com/view/maria-chara/home")
                      ("Asimina S. Hamakiotes" . "https://asiminah.github.io")
                      ("Kiran S. Kedlaya" . "https://kskedlaya.org")
                      "Gustavo Rama")
            :venue (:name "Journal of Number Theory"
			  :url "https://www.sciencedirect.com/science/article/pii/S0022314X25001751?via%3Dihub"
			  :volume "278" :year "2026" :pages "977-1010")
            :text human :understood all
            :links ((doi . "https://www.sciencedirect.com/science/article/pii/S0022314X25001751?via%3Dihub")
                    (mr . "4927618")
                    (arxiv . "2412.12467")
                    (code . "https://github.com/sarangop1728/twice-class-number"))
            :image (:src "images/thumbs/oaxaca.png" :href "images/oaxaca.png" :alt "Positive graph"))

    (:title "Galois groups of low dimensional abelian varieties over finite fields"
            :authors (("Sam Frengley" . "https://samfrengley.github.io")
                      ("Sameera Vemulapalli" . "https://sites.google.com/view/sameeravemulapalli/home"))
            :venue (:name "Transactions of the American Mathematical Society"
			    :url "https://doi.org/10.1090/tran/9733"
			    :year "2026" :pages "published electronically")
            :text human :understood all
            :links ((arxiv . "2412.03358")
                    (code . "https://github.com/sarangop1728/Galois-Frob-Polys"))
            :image (:src "images/thumbs/W6.png" :href "images/W6.png" :alt "The W6 graph"))

    (:title "Frobenius distributions of low dimensional abelian varieties over finite fields"
            :authors (("Deewang Bhamidipati" . "https://bdeewang.com")
                      ("Soumya Sankar" . "https://sites.google.com/site/soumya3sankar/"))
            :venue (:name "International Mathematics Research Notices"
			  :url "https://academic.oup.com/imrn/article-abstract/2024/16/11989/7708716"
			  :volume "2024" :year "2024" :number "16" :pages "11989-12020")
            :text human :understood all
            :links ((arxiv . "2306.02237")
                    (code . "https://github.com/sarangop1728/Frobenius-distributions-AVs-Fq"))
            :image (:src "images/thumbs/3.4.ab_ad_m.gif" :href "images/3.4.ab_ad_m.gif" :alt "Frobenius distribution animation"))

    (:title "Mertens' theorem for Chebotarev sets"
            :authors (("Daniel Keliher" . "https://www.danielkeliher.com")
                      ("Chris Keyes" . "https://c-keyes.github.io"))
            :venue (:name "International Journal of Number Theory"
			  :url "https://www.worldscientific.com/doi/10.1142/S1793042122500932"
			  :volume "18" :year "2022" :number "8" :pages "1823-1842")
            :text human :understood all
            :links ((mr . "4439576")
                    (arxiv . "2103.14747"))
            :image (:src "images/thumbs/mertens.png" :href "images/mertens.png" :alt "Table summary"))

    (:title "The global field Euler function"
            :authors ("Juan Diego Rojas")
            :venue (:name "Research in the Mathematical Sciences"
			  :url "https://link.springer.com/article/10.1007/s40687-020-00218-3"
			  :volume "7" :year "2020" :number "3" :pages "Paper No. 19, 21 pp.")
            :text human :understood all
            :links ((mr . "4123394")
                    (arxiv . "2005.04521"))
            :image (:src "images/thumbs/euler.png" :href "images/euler.png" :alt "Graph of the Euler function"))))

(defun sap/papers-html (&optional ai)
  "Render `sap/papers' as the HTML list on the home page.
Without AI, the articles, numbered down to 1; with AI non-nil, the
AI-generated works instead, numbered A1, A2, ...."
  (let* ((n 0)
	 ;; --- helpers -------------------------------------------------------
	 (esc (lambda (s)          ; escape for an HTML attribute (XHTML-valid &amp;)
		(replace-regexp-in-string
		 "\"" "&quot;"
		 (replace-regexp-in-string "&" "&amp;" (or s "")))))
	 (link (lambda (url label &optional class)
		 (format "<a href=\"%s\"%s>%s</a>"
			 (funcall esc url)
			 (if class (format " class=\"%s\"" class) "")
			 label)))

	 ;; "A", "A and B", "A, B, and C"
	 (join (lambda (xs)
		 (pcase (length xs)
                   (0 "")
                   (1 (car xs))
                   (2 (concat (nth 0 xs) " and " (nth 1 xs)))
                   (_ (concat (mapconcat #'identity (butlast xs) ", ")
                              ", and " (car (last xs)))))))

	 (authors-html
          (lambda (as)
            (when as
              (concat "with "
                      (funcall join
                               (mapcar (lambda (a)
					 (if (consp a)
                                             (funcall link (cdr a) (car a))
                                           a))
                                       as))
                      "."))))

	 (venue-html
          (lambda (v)
            (when v
              (let* ((name (plist-get v :name))
                     (url (plist-get v :url))
                     (prefix (plist-get v :prefix))
                     (vol (plist-get v :volume))
                     (year (plist-get v :year))
                     (num (plist-get v :number))
                     (pages (plist-get v :pages))
                     (title (if url
				(funcall link url name "journal")
                              (format "<a class=\"journal\">%s</a>" name)))
                     (cite (concat (when vol (format " <b>%s</b>" vol))
                                   (when year (format " (%s)" year))
                                   (when num (format ", no. %s" num))
                                   (when pages (format ", %s" pages)))))
		;; ":pages \"Paper No. 19, 21 pp.\"" already ends in a period
		(concat (when prefix (concat prefix " ")) title cite
			(if (string-suffix-p "." cite) "" "."))))))

	 (links-html
          (lambda (ls)
            (let* ((get (lambda (k) (cdr (assq k ls))))
                   (parts
                    (delq nil
                          (list
                           (when (funcall get 'pdf)
                             (funcall link (funcall get 'pdf) "pdf"))
                           (when (funcall get 'doi)
                             (funcall link (funcall get 'doi) "DOI"))
                           (when (funcall get 'mr)
                             (funcall link
                                      (concat "https://mathscinet.ams.org/mathscinet/article?mr="
                                              (funcall get 'mr))
                                      (concat "MR " (funcall get 'mr)) "mr"))
                           (when (funcall get 'hexagon)
                             (funcall link
                                      (concat "https://hexagonmath.org/" (funcall get 'hexagon))
                                      (funcall get 'hexagon) "cv-tt"))
                           (when (funcall get 'arxiv)
                             (funcall link
                                      (concat "https://arxiv.org/abs/" (funcall get 'arxiv))
                                      (funcall get 'arxiv) "arxiv cv-tt"))
                           (when (funcall get 'code)
                             (funcall link (funcall get 'code) "code" "code"))))))
              (dolist (e ls)
		(when (eq (car-safe e) 'extra)
                  (setq parts (append parts
                                      (list (funcall link (nth 2 e) (nth 1 e) (nth 3 e)))))))
              (when parts
		(concat "(" (mapconcat #'identity parts ", ") ")")))))

	 (image-html
          (lambda (im)
            (when im
              (let* ((src (plist-get im :src))
                     (href (or (plist-get im :href) src))
                     (alt (or (plist-get im :alt) "")))
		(format (concat "<div class=\"paper-image\">"
				"<a href=\"%s\"><img src=\"%s\" alt=\"%s\" loading=\"lazy\" /></a>"
				"</div>")
			(funcall esc href) (funcall esc src) (funcall esc alt))))))

	 (paper-html
          (lambda (p)
            (let* ((as (plist-get p :authors))
                   ;; "Title, with A and B." vs. "Title." when solo
                   (sep (if as "," "."))
                   (lines (delq nil (list (funcall authors-html as)
                                          (funcall venue-html (plist-get p :venue))
                                          (funcall links-html
                                                   (if (plist-get p :hexagon)
                                                       (cons (cons 'hexagon (plist-get p :hexagon))
                                                             (plist-get p :links))
                                                     (plist-get p :links))))))
                   (note (plist-get p :note)))
              (concat (if ai
                          (format "<li class=\"paper\" style=\"list-style-type: 'A%d. '\">\n"
                                  (setq n (1+ n)))
                        "<li class=\"paper\">\n")
                      "<div class=\"ref-container\">\n"
                      "<div class=\"paper-meta\">\n"
                      (format "<b>%s</b>%s" (plist-get p :title) sep)
                      (when lines (concat "<br />\n" (mapconcat #'identity lines "<br />\n")))
                      "<br />\n" (sap/papers--html-tag p)
                      (if note (format "<br />\n<span class=\"cv-meta\">%s</span>" note) "")
                      "\n</div>\n"
                      (or (funcall image-html (plist-get p :image)) "")
                      "\n</div>\n</li>")))))


    (concat (if ai "<ol class=\"paper-list\">\n"
              "<ol reversed=\"reversed\" class=\"paper-list\">\n")
            (mapconcat paper-html
                       (seq-filter (lambda (p) (and (not (plist-get p :cv-only))
                                                    (eq (and ai t) (eq (plist-get p :text) 'ai))))
                                   sap/papers)
                       "\n")
            "\n</ol>\n")))

(defun sap/papers--join (xs)
  "\"A\", \"A and B\", \"A, B, and C\"."
  (pcase (length xs)
    (0 "")
    (1 (car xs))
    (2 (concat (nth 0 xs) " and " (nth 1 xs)))
    (_ (concat (mapconcat #'identity (butlast xs) ", ")
               ", and " (car (last xs))))))

(defun sap/papers--org-link (class url text &optional font)
  "Link TEXT to URL in the colour of CLASS, as org export snippets.
CLASS is one of the home page's link classes, \"arxiv\", \"journal\" or \"code\",
or \"hexagon\", which has the default blue.  FONT is `it' (italic), `tt'
(typewriter, for identifiers) or nil."
  (concat (format "@@latex:\\cvlink{%s}{%s}{%s@@" class
                  (replace-regexp-in-string "[%#]" "\\\\\\&" url)
                  (pcase font ('it "\\itshape ") ('tt "\\ttfamily ") (_ "")))
          (format "@@html:<a class=\"%s%s\" href=\"%s\">%s@@" class
                  (if (eq font 'tt) " cv-tt" "")
                  (replace-regexp-in-string "&" "&amp;" url nil t)
                  (if (eq font 'it) "<i>" ""))
          text
          (format "@@latex:}@@@@html:%s</a>@@" (if (eq font 'it) "</i>" ""))))

(defun sap/papers--org-venue (v)
  "Org markup for venue plist V, e.g. \"Journal 278 (2026), 977--1010.\"
The name links to the journal version if V has a `:url'."
  (let* ((vol (plist-get v :volume))
         (year (plist-get v :year))
         (num (plist-get v :number))
         (pages (plist-get v :pages))
         (cite (concat (when vol (concat " " vol))
                       (when year (format " (%s)" year))
                       (when num (format ", no. %s" num))
                       (when pages
                         (concat ", " (replace-regexp-in-string
                                       "\\([0-9]\\)-\\([0-9]\\)" "\\1--\\2" pages))))))
    (concat (when (plist-get v :prefix) (concat (plist-get v :prefix) " "))
            (if (plist-get v :url)
                (sap/papers--org-link "journal" (plist-get v :url) (plist-get v :name) 'it)
              (concat "@@latex:\\emph{@@@@html:<i>@@" (plist-get v :name)
                      "@@latex:}@@@@html:</i>@@"))
            cite
            (if (string-suffix-p "." cite) "" "."))))

(defun sap/papers--org-meta (s)
  "Set the org text S in the CV's secondary colour."
  (concat "@@latex:{\\color{cvmuted}@@@@html:<span class=\"cv-meta\">@@"
          s "@@latex:}@@@@html:</span>@@"))

(defconst sap/papers-tags
  '((:status "Status" ""
             (preprint "preprint" "blue0")
             (submitted "submitted" "blue1")
             (accepted "accepted" "blue2"))
    (:text "Origin of the text" "Text: "
           (human "human" "grey0")
           (mix "mix" "grey1")
           (ai "AI" "grey2"))
    (:understood "Checked and understood by a human" "Understood: "
                 (all "all" "grey0")
                 (some "some" "grey1")
                 (none "none" "grey2")))
  "Tags of the papers: (KEY HEADING PREFIX (VALUE LABEL STYLE)...).
Both the tags on the papers and their key are drawn from this table.  STYLE is
a cell style, defined for the web pages in papers.css and for the PDF in the
CV's org file.  Both fix one width per KEY, so that the tags line up.")

(defun sap/papers--tag-value (p key)
  "Value of tag KEY for paper P, with the default for `:status'."
  (or (plist-get p key)
      (when (eq key :status)
        (if (plist-get p :venue) 'accepted 'preprint))))

(defun sap/papers--org-tag (p)
  "Tags of paper P as org export snippets."
  (let (latex html)
    (dolist (tag sap/papers-tags)
      (let* ((value (sap/papers--tag-value p (car tag)))
             (cell (assq value (nthcdr 3 tag))))
        (when value
          (unless cell
            (error "Bad %s %S in %S" (car tag) value (plist-get p :title)))
          (let ((label (concat (nth 2 tag) (nth 1 cell)))
                (width (substring (symbol-name (car tag)) 1)))
            (push (format "\\cvcell{%s}{%s}{%s}" (nth 2 cell) width label) latex)
            (push (format "<span class=\"cv-cell %s cv-w-%s\">%s</span>" (nth 2 cell) width label)
                  html)))))
    (format "@@latex:\\cvtag{%s}@@@@html:<span class=\"cv-tag\">%s</span>@@"
            (mapconcat #'identity (nreverse latex) "\\cvcellsep ")
            (mapconcat #'identity (nreverse html) " "))))

(defun sap/papers--html-tag (p)
  "Tags of paper P as HTML."
  (let ((org (sap/papers--org-tag p)))
    (substring org (+ 7 (string-match "@@html:" org)) -2)))

(defun sap/papers-html-key ()
  "The key to the tags as HTML, for the home page."
  (concat "<span class=\"cv-key\">"
          (mapconcat
           (lambda (tag)
             (format "<span class=\"cv-scale\"><b>%s</b><span class=\"cv-steps\">%s</span></span>"
                     (nth 1 tag)
                     (mapconcat (lambda (c) (format "<span class=\"cv-cell %s\">%s</span>"
                                                    (nth 2 c) (nth 1 c)))
                                (nthcdr 3 tag) "")))
           sap/papers-tags "")
          "</span>\n<span class=\"cv-meta cv-key-note\">The text and understanding scales follow "
          "<a href=\"https://hexagonmath.org\">Hexagon</a>.</span>\n"))

(defun sap/papers-org-key ()
  "The key to the tags, as an org paragraph: one three-step scale per tag."
  (let ((latex (mapconcat
                (lambda (tag)
                  (format "\\cvscale{%s}{%s}" (nth 1 tag)
                          (mapconcat (lambda (c) (format "\\cvstep{%s}{%s}" (nth 2 c) (nth 1 c)))
                                     (nthcdr 3 tag) "\\cvstepsep ")))
                sap/papers-tags "\\hfill "))
        (html (mapconcat
               (lambda (tag)
                 (format "<span class=\"cv-scale\"><b>%s</b><span class=\"cv-steps\">%s</span></span>"
                         (nth 1 tag)
                         (mapconcat (lambda (c) (format "<span class=\"cv-cell %s\">%s</span>"
                                                        (nth 2 c) (nth 1 c)))
                                    (nthcdr 3 tag) " ")))
               sap/papers-tags "")))
    (concat (format "@@latex:\\cvkey{%s}@@@@html:<span class=\"cv-key\">%s</span>@@\n" latex html)
            "@@latex:{\\footnotesize\\color{cvmuted}@@@@html:<span class=\"cv-meta cv-key-note\">@@"
            "The text and understanding scales follow [[https://hexagonmath.org][Hexagon]]."
            "@@latex:\\par}\\vspace{1.6ex}@@@@html:</span>@@\n\n")))

(defun sap/papers--org-item (p label)
  "Org description-list item for paper P, numbered LABEL, as in the CV."
  (let* ((links (plist-get p :links))
         (venue (plist-get p :venue))
         (arxiv (alist-get 'arxiv links))
         (hexagon (plist-get p :hexagon))
         ;; The code: a `code' link, else an extra labelled "code", else any
         ;; extra of class "code", under its own label.
         (extra (or (seq-find (lambda (l) (and (eq (car l) 'extra) (equal (nth 1 l) "code")))
                              links)
                    (seq-find (lambda (l) (and (eq (car l) 'extra) (equal (nth 3 l) "code")))
                              links)))
         (code (or (alist-get 'code links) (nth 2 extra)))
         (code-label (if (or (alist-get 'code links) (equal (nth 1 extra) "code"))
                         "Code"
                       (nth 1 extra)))
         (as (plist-get p :authors))
         (meta (delq nil
                     (list
                      (when as
                        (concat "With "
                                (sap/papers--join
                                 (mapcar (lambda (a) (if (consp a) (car a) a)) as))
                                "."))
                      (when venue (sap/papers--org-venue venue))
                      (when arxiv
                        (concat "[" (sap/papers--org-link
                                     "arxiv" (concat "https://arxiv.org/abs/" arxiv) arxiv 'tt)
                                "]."))
                      (when hexagon
                        (concat "[" (sap/papers--org-link
                                     "hexagon" (concat "https://hexagonmath.org/" hexagon) hexagon 'tt)
                                "]."))
                      (when code
                        (concat (sap/papers--org-link
                                 "code"
                                 ;; Relative links are relative to the home page.
                                 (if (string-match-p "\\`https?:" code) code
                                   (concat "https://sarangop1728.github.io/" code))
                                 code-label)
                                ".")))))
         (note (plist-get p :note)))
    (mapconcat #'identity
               (delq nil
                     (list (format "- %s :: %s" label (plist-get p :title))
                           (when meta
                             (sap/papers--org-meta (mapconcat #'identity meta " ")))
                           (sap/papers--org-tag p)
                           (when note (sap/papers--org-meta note))))
               ;; Not Org's own line break: it exports as \\[0pt], after which
               ;; LaTeX may break the page in the middle of a paper.
               "@@latex:\\\\*@@@@html:<br />@@\n  ")))

(defun sap/papers-org (&optional ai)
  "Render `sap/papers' as an org description list, for the CV.
Without AI, the articles, numbered down to 1 in the order of `sap/papers'.
With AI non-nil, the AI-generated works instead, numbered A1, A2, ....  Org
markup rather than HTML, so that one list exports to both LaTeX and HTML."
  (let* ((ai-p (lambda (p) (eq (plist-get p :text) 'ai)))
         (papers (if ai (seq-filter ai-p sap/papers) (seq-remove ai-p sap/papers)))
         (n (1+ (length papers))))
    (concat (mapconcat
             (lambda (p)
               (setq n (1- n))
               (sap/papers--org-item p (format (if ai "A%d" "%d") n)))
             papers "\n")
            "\n")))

(provide 'papers)
;;; papers.el ends here
