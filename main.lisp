;; Datei: main.lisp

;; 1. Die Struktur eines Knotens im ternären Baum (TST)
(defstruct tst-node
  char
  name
  left
  mid   ; Speichert eine Logikfunktion
  right
  (score 1.0))

;; 2. Daten laden (Include)
(load "data.lisp")

;; 3. Funktion zum Zusammensetzen des TST-Baums
(defun build-tst (data-list)
  (let ((root nil))
    (dolist (item data-list root)
      (let ((new-node (make-tst-node
                       :char (getf item :char)
                       :name (getf item :name)
                       :mid  (eval (getf item :logic)))))
        (if (null root)
            (setf root new-node)
            (let ((curr root))
              (loop while (tst-node-left curr)
                    do (setf curr (tst-node-left curr)))
              (setf (tst-node-left curr) new-node)))))))

;; 4. Die Denk- und Bewertungsfunktion
(defun think (node query-char properties)
  (if (null node)
      "Objekt nicht gefunden"
      (if (char= query-char (tst-node-char node))
          (progn
            (format t "[Cognition] Überprüfung des Objekts: ~A~%" (tst-node-name node))
            (if (funcall (tst-node-mid node) properties)
                (format t " -> Ergebnis: Eigenschaften BESTÄTIGT für ~A!~%" (tst-node-name node))
                (format t " -> Ergebnis: Eigenschaftenfehler für ~A.~%" (tst-node-name node))))
          (think (tst-node-left node) query-char properties))))

;; --- START ---
(defparameter *mind-root* (build-tst *raw-data*))

(format t "=== TEST INCLUDE DURCH LOAD ===~%~%")

;; Überprüfung der Zwiebel (#\Z)
(think *mind-root* #\Z '(:taste :bitter :poison nil))
