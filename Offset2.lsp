; OFFSET2 AutoLISP
; ------------------------------------------------
; Offset 2D objects to both sides at once in AutoCAD
; ------------------------------------------------
; - LINE, ARC, CIRCLE, ELLIPSE, SPLINE, LWPOLYLINE, 2D POLYLINE,
;   XLINE and RAY
; - Source object can be kept or erased
; - New objects are created on the source layer or the current layer
; - The distance and options are remembered for later use
; ------------------------------------------------
; v1.0
; 29/12/2026
; https://github.com/mesutakcan/OFFSET2-AutoLISP
;-------------------------------------------------
; Mesut Akcan
; makcan@gmail.com
; https://mesutakcan.blogspot.com
; https://www.youtube.com/@mesutakcan
;-------------------------------------------------

; O2 is a shortcut for OFFSET2
(defun c:O2 nil (c:OFFSET2))

(defun c:OFFSET2 (/ x d sel obj pt gap _echo prev *error*)

	; Close the open undo group and restore command echo on error or cancel
  (defun *error* (msg)
    (if _echo
      (progn
        (command-s "_.UNDO" "_E")
        (setvar "CMDECHO" _echo)
      )
    )
    (if (not (wcmatch (strcase msg) "*BREAK*,*CANCEL*,*QUIT*,*EXIT*"))
      (princ (strcat "\nError: " msg))
    )
    (princ)
  )

  ; Initialize global variables for remembering options
  (or *o2-erase* (setq *o2-erase* "No"))
  (or *o2-layer* (setq *o2-layer* "Source"))

	; Prompt for offset distance and options until a distance is entered or the default is accepted
  (while
    (progn
      (princ (strcat "\nCurrent settings: Erase source=" *o2-erase*
                     "  Layer=" *o2-layer*))
      ; A distance is mandatory when there is no positive default
      (initget (if (> (getvar "OFFSETDIST") 0) 6 7) "Erase Layer")
      ; Get the offset distance or an option from the user
      (setq x (getdist
                (strcat "\nSpecify offset distance or [Erase/Layer]"
                        (if (> (getvar "OFFSETDIST") 0)
                          (strcat " <" (rtos (getvar "OFFSETDIST")) ">")
                          ""
                        )
                        ": "
                )
              )
      )
      (= (type x) 'STR) ; Check if the user entered a string (Erase or Layer) instead of a distance
    )
    (cond
      ; If the user entered "Erase", prompt for whether to erase the source object
      ((= x "Erase")
       (initget "Yes No")
       (if (setq x (getkword (strcat "\nErase source object after offsetting? [Yes/No] <"
                                     *o2-erase* ">: ")))
         (setq *o2-erase* x))
      )
      ; If the user entered "Layer", prompt for which layer to create the offset objects on		
      (T
       (initget "Current Source")
       (if (setq x (getkword (strcat "\nEnter layer option for offset objects [Current/Source] <"
                                     *o2-layer* ">: ")))
         (setq *o2-layer* x)
       )
      )
    )
  )

  (if x (setvar "OFFSETDIST" x)) ; Set the offset distance if a valid distance was entered
  (setq d (getvar "OFFSETDIST")) ; Store the offset distance in a local variable

	; Prompt for objects to offset until the user exits
  (while (setq sel (entsel "\nSelect object <exit>: "))
    (setq obj (car sel)) ; Get the entity name of the selected object
    ; Check if the selected object is a supported type and get a point on it
    (if (and (wcmatch (cdr (assoc 0 (entget obj)))
                      "LINE,ARC,CIRCLE,ELLIPSE,SPLINE,LWPOLYLINE,POLYLINE,XLINE,RAY")
             (setq pt (osnap (cadr sel) "_nea")))
      ; If the selected object is supported, perform the offset operation
      (progn
        ; Tiny steps in opposite directions from a point on the curve land on
        ; different sides unless the tangent there is parallel to the step
        (setq gap (* (getvar "VIEWSIZE") 1e-5) ; Tiny step size
              _echo (getvar "CMDECHO") ; Remember the current CMDECHO value
              prev (entlast) ; Remember the last entity before offsetting
				)
        (setvar "CMDECHO" 0) ; Suppress command echoing for cleaner output
        (command "_.UNDO" "_BE") ; Begin an undo group
        ; Offset to one side, using the source layer or the current layer
        (command "_.OFFSET" "_E" "_N" "_L" (strcat "_" *o2-layer*)
                 d sel "_non" (polar pt 1.234 gap) "")
        ; Offset to the other side, OFFSET remembers the erase and layer settings
        (command "_.OFFSET" d sel "_non" (polar pt 1.234 (- gap)) "")
        
        ; Keep the source if no new object was created
        (if (and (= *o2-erase* "Yes") (not (eq prev (entlast))))
          (entdel obj)) ; Erase the source object
        (command "_.UNDO" "_E") ; End the undo group
        (setvar "CMDECHO" _echo) ; Restore the original CMDECHO value
        (setq _echo nil) ; Reset _echo so *error* does not end an already closed undo group
      )
			; Unsupported object type or no snap point found, display a message
      (princ "\nCannot offset that object.")
    )
  ) 
  (princ)
)

(princ "\n OFFSET2.LSP loaded. Type OFFSET2 or O2 to run.")
(princ "\n v1.0 :: 2026.12 Mesut Akcan")
(princ)