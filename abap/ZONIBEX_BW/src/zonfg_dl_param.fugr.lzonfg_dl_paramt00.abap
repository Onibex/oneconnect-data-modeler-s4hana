*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZONTA_DL_PARAM..................................*
DATA:  BEGIN OF STATUS_ZONTA_DL_PARAM                .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_DL_PARAM                .
CONTROLS: TCTRL_ZONTA_DL_PARAM
            TYPE TABLEVIEW USING SCREEN '0001'.
*.........table declarations:.................................*
TABLES: *ZONTA_DL_PARAM                .
TABLES: ZONTA_DL_PARAM                 .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
