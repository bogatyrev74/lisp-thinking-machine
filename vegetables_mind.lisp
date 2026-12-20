;; Struktur eines dynamischen TST-Knotens (Ternärer Konzeptbaum).
(defstruct tst-node
  char        ; Symbol für die Schnellnavigation nach Titel
  name        ; Konzeptname (z. B. „Karotte“)
  left        ; Alternative (<)
  mid         ; Bedeutung / Eigenschaften / Ausführbarer Code (=)
  right       ; Alternative (>)
  (score 1.0)) ; Dynamische Bewertung (wie erfolgreich die Regel ist)

;; Die Funktion des „Denkens“ und der Klassifizierung
(defun evaluate-vegetable (node query-char properties)
  (if (null node)
      '(:unknown-concept "Mir ist kein solches Objekt in der Speicherstruktur bekannt.")
    (let ((node-char (tst-node-char node)))
      (cond
        ((char< query-char node-char)
         (evaluate-vegetable (tst-node-left node) query-char properties))

        ((char> query-char node-char)
         (evaluate-vegetable (tst-node-right node) query-char properties))

        (t
         ;; Knoten gefunden! Werte die eingehenden Eigenschaften mithilfe von Lisp-Code im Knoten aus.
         (format t "[Cognition] Konzept: ~A | Überprüfung der Eigenschaften: ~A~%" (tst-node-name node) properties)
         (let ((result (funcall (tst-node-mid node) properties)))
           ;; Selbstmodifikation: Wenn die Logik funktioniert, erhöhen wir das Gewicht des Knotens.
           (setf (tst-node-score node) (+ (tst-node-score node) 0.2))
           (format t "[Plasticity] Knotengewicht '~A' wuchs zu ~A~%" (tst-node-name node) (tst-node-score node))
           result))))))

;; --- Aufbau eines dynamischen Speichers (Wissensbasis) ---

;; 1. Karotte (Beispiel)
(defparameter *node-carrot*
  (make-tst-node
   :char #\K ; von „Karotte“
   :name "Karotte"
   :mid (lambda (props)
          (let ((taste (getf props :taste))
                (edible (getf props :edible)))
            (if (and (eq taste :sweet) edible)
                "Dies ist ein gesundes Wurzelgemüse: süß und essbar!"
                "Geschmacksklassifizierungsfehler.")))))

;; 2. Wolfsbeere (oder ein herkömmlicher bitterer, ungenießbarer Gegenstand)
(defparameter *node-poison*
  (make-tst-node
   :char #\W ; von „Wolfsbeeren“
   :name "Die Beere ist ungenießbar."
   :mid (lambda (props)
          (let ((taste (getf props :taste))
                (edible (getf props :edible)))
            (if (and (eq taste :bitter) (not edible))
                "Vorsicht! Bittere und ungenießbare Substanzen sind Gift!"
                "Widerspruch in den Eigenschaften.")))))

;; Verknüpfung von Knoten im TST-Baum um das Wurzelkonzept
(setf (tst-node-right *node-carrot*) *node-poison*) ; W > K, also rechts

;; --- Testen eines „Denksystems“ ---

(format t "--- Test 1: Abfragen von Karotteneigenschaften ---~%")
(let ((properties '(:taste :sweet :edible t)))
  (print (evaluate-vegetable *node-carrot* #\K properties)))

(format t "~%--- Test 2: Abfragen der Eigenschaften eines gefährlichen Objekts ---~%")
(let ((properties '(:taste :bitter :edible nil)))
  (print (evaluate-vegetable *node-carrot* #\W properties)))
