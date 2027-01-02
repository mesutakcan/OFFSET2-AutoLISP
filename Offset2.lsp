; OFFSET2 AutoLISP
; ------------------------------------------------
; Offset 2D objects to both sides at once in AutoCAD
; ------------------------------------------------
; - LINE, ARC, CIRCLE, ELLIPSE, SPLINE, LWPOLYLINE, 2D POLYLINE,
;   XLINE and RAY
; - Source object can be kept or erased
; - New objects are created on the source layer or the current layer
; - The distance and options are remembered for later use
; - The Distance option changes the value for the next objects
; ------------------------------------------------
; v1.1
; 02/01/2027
; https://github.com/mesutakcan/OFFSET2-AutoLISP
;-------------------------------------------------
; Mesut Akcan
; makcan@gmail.com
; https://mesutakcan.blogspot.com
; https://www.youtube.com/@mesutakcan
;-------------------------------------------------

; O2 is an alias for OFFSET2
(defun c:O2 nil (c:OFFSET2))

(defun c:OFFSET2 (/ x d sel obj el typ pt _echo offset-both ask-distance cancel-pending _undo *error*)

  ; Close an open undo group and restore command echo on error or cancel
  (defun *error* (msg)
    (if _undo (command-s "_.UNDO" "_E"))
    (if _echo (setvar "CMDECHO" _echo))
    (if (not (wcmatch (strcase msg) "*BREAK*,*CANCEL*,*QUIT*,*EXIT*"))
      (princ (strcat "\nError: " msg))
    )
    (princ)
  )

  ; Cancel OFFSET if it is still waiting for input after a rejected object
  (defun cancel-pending ()
    (if (= 1 (logand 1 (getvar "CMDACTIVE"))) (command))
  )

  ; Offset obj to both sides with the distance d
  (defun offset-both (/ gap prev ang q near)
    ; Tiny steps in opposite directions from a point on the curve land on
    ; different sides, as long as the step is not parallel to the tangent
    (setq gap (* (getvar "VIEWSIZE") 1e-5) ; Tiny step size
          prev (entlast) ; Remember the last entity before offsetting
          ang 1.234 ; Step direction in radians
          q (polar pt ang gap)
          near (osnap q "_nea")
    )
    ; A step that stays close to the curve is nearly parallel to it, turn it 90 degrees
    (if (and near (< (distance q near) (* 0.5 gap)))
      (setq ang (+ ang (/ pi 2))))
    ; One U reverts the whole session, the group opens with the first offset
    (if (not _undo)
      (progn
        (command "_.UNDO" "_BE")
        (setq _undo T)))
    ; Offset to one side, using the source layer or the current layer
    (command "_.OFFSET" "_E" "_N" "_L" (strcat "_" *o2-layer*)
             d (list obj pt) "_non" (polar pt ang gap) "")
    (cancel-pending)
    ; Offset to the other side, OFFSET remembers the erase and layer settings
    (command "_.OFFSET" d (list obj pt) "_non" (polar pt ang (- gap)) "")
    (cancel-pending)
    ; Keep the source if no new object was created
    (if (and (= *o2-erase* "Yes") (not (eq prev (entlast))))
      (entdel obj)) ; Erase the source object
  )

  ; Initialize global variables for remembering options
  (or *o2-erase* (setq *o2-erase* "No"))
  (or *o2-layer* (setq *o2-layer* "Source"))

  ; Ask for the distance and options, also used by the Distance option
  (defun ask-distance ()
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
  )

  (ask-distance)

  (setq _echo (getvar "CMDECHO")) ; Remember the current CMDECHO value
  (setvar "CMDECHO" 0) ; Suppress command echoing for cleaner output

  ; Prompt for objects until the user presses Enter or picks Exit
  (while
    (progn
      (setvar "ERRNO" 0) ; entsel returns nil for both Enter and a missed pick
      (initget "Distance Exit")
      (setq sel (entsel "\nSelect object or [Distance/Exit] <exit>: "))
      (and (not (equal sel "Exit")) (or sel (/= (getvar "ERRNO") 52))) ; 52 means Enter
    )
    (cond
      ; A missed pick, prompt again
      ((not sel))
      ; Ask for a new distance for the next objects
      ((equal sel "Distance")
       (ask-distance)
      )
      ; Reject locked layers here, so that no empty undo group is created
      ((= 4 (logand 4 (cdr (assoc 70 (tblsearch "LAYER" (cdr (assoc 8 (entget (car sel)))))))))
       (princ "\nThe object is on a locked layer.")
      )
      ; Check if the selected object is a supported type and get a point on it
      ((and (setq el (entget (setq obj (car sel)))
                  typ (cdr (assoc 0 el)))
            (or (wcmatch typ "LINE,ARC,CIRCLE,ELLIPSE,SPLINE,LWPOLYLINE,XLINE,RAY")
                ; 88 = 3D polyline (8) + polygon mesh (16) + polyface mesh (64)
                (and (= typ "POLYLINE") (zerop (logand (cdr (assoc 70 el)) 88))))
            (setq pt (osnap (cadr sel) "_nea")))
       (offset-both)
      )
      ; Unsupported object type or no snap point found, display a message
      (T (princ "\nCannot offset that object."))
    )
  )

  (if _undo (command "_.UNDO" "_E")) ; Close the undo group of the session
  (setvar "CMDECHO" _echo) ; Restore the original CMDECHO value
  (princ)
)

(princ "\n OFFSET2.LSP loaded. Type OFFSET2 or O2 to run.")
(princ "\n v1.1 :: 2027.01.02 Mesut Akcan")
(princ)