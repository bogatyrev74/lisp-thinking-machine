;; Datei: data.lisp
(defparameter *raw-data*
'((:char #\G :name "Gurke"
   :logic (lambda (p) (and (eq (getf p :taste) :fresh) (not (getf p :poison)))))

  (:char #\Z :name "Zwiebel"
   :logic (lambda (p) (and (eq (getf p :taste) :bitter) (not (getf p :poison)))))

  (:char #\W :name "Wolfsbeeren"
   :logic (lambda (p) (and (not (eq (getf p :taste) :bitter)) (getf p :poison))))))
