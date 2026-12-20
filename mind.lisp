;; Definition der TST-Knotenstruktur (Trinity Meaning Tree).
(defstruct tst-node
  char          ; Konzeptsymbol
  left          ; Alternative (<)
  mid           ; Ausführlicher / Ausführbarer Lisp-Code (=)
  right         ; Alternative (>)
  (score 1.0))  ; Dynamische Nutzenbewertung

;; Die „Denkfunktion“: Baumdurchlauf, Codeauswertung und Ausführung zur Laufzeit
(defun think (node stream)
  (if (null node)
      '(:dead-end)
    (let ((current-char (car stream)))
      (cond
        ;; Ist das Symbol kleiner als der aktuelle Knoten, gehe nach links.
        ((and current-char (char< current-char (tst-node-char node)))
         (think (tst-node-left node) stream))

        ;; Wenn es größer ist, gehen wir nach rechts.
        ((and current-char (char> current-char (tst-node-char node)))
         (think (tst-node-right node) stream))

        ;; Match (=): Tauche ein und führe den Knotencode aus.
        (t
         (format t "[Think] Ich habe einen Knoten gefunden: ~A | Lisp-Code ausführen...~%" (tst-node-char node))
         ;; Dynamische Auswertung von Code, der direkt in einer Datenstruktur gespeichert ist
         (let ((result (eval (tst-node-mid node))))
           ;; Dynamische Anpassung der Knotengewichtung (Punktzahl) in Echtzeit
           (setf (tst-node-score node) (+ (tst-node-score node) 0.1))
           (format t "[Think] Die Bewertung des Knotens '~A' wurde auf ~A erhöht.~%"
                   (tst-node-char node) (tst-node-score node))
           result))))))

;; --- Initialisierung des minimalen „Speichers“ der Maschine ---
;; Wir erstellen einen Knoten 'A', in den der ausführbare Lisp-Code eingebettet ist.
(defparameter *root*
  (make-tst-node
   :char #\A
   :mid '(+ 40 2))) ; Daten entsprechen Code: Das Ergebnis der Berechnung ist 42.

;; --- Den Test ausführen ---
(format t "--- Start der ternären Lisp-Maschine ---~%~%")
(print (think *root* (coerce "A" 'list)))
(format t "~%Fertig!")
