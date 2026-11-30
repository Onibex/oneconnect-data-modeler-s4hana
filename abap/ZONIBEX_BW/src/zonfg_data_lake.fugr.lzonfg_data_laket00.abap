*---------------------------------------------------------------------*
*    view related data declarations
*---------------------------------------------------------------------*
*...processing: ZONTA_CUST_DL...................................*
DATA:  BEGIN OF STATUS_ZONTA_CUST_DL                 .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_CUST_DL                 .
CONTROLS: TCTRL_ZONTA_CUST_DL
            TYPE TABLEVIEW USING SCREEN '0003'.
*...processing: ZONTA_CUST_DLEXT................................*
DATA:  BEGIN OF STATUS_ZONTA_CUST_DLEXT              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_CUST_DLEXT              .
CONTROLS: TCTRL_ZONTA_CUST_DLEXT
            TYPE TABLEVIEW USING SCREEN '9003'.
*...processing: ZONTA_DATA_LAKE.................................*
DATA:  BEGIN OF STATUS_ZONTA_DATA_LAKE               .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_DATA_LAKE               .
CONTROLS: TCTRL_ZONTA_DATA_LAKE
            TYPE TABLEVIEW USING SCREEN '0001'.
*...processing: ZONTA_DL_ALIAS..................................*
DATA:  BEGIN OF STATUS_ZONTA_DL_ALIAS                .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_DL_ALIAS                .
CONTROLS: TCTRL_ZONTA_DL_ALIAS
            TYPE TABLEVIEW USING SCREEN '9006'.
*...processing: ZONTA_DL_COLUMNS................................*
DATA:  BEGIN OF STATUS_ZONTA_DL_COLUMNS              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_DL_COLUMNS              .
CONTROLS: TCTRL_ZONTA_DL_COLUMNS
            TYPE TABLEVIEW USING SCREEN '9002'.
*...processing: ZONTA_DL_EXTFILT................................*
DATA:  BEGIN OF STATUS_ZONTA_DL_EXTFILT              .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_DL_EXTFILT              .
CONTROLS: TCTRL_ZONTA_DL_EXTFILT
            TYPE TABLEVIEW USING SCREEN '9005'.
*...processing: ZONTA_DL_EXTKEY.................................*
DATA:  BEGIN OF STATUS_ZONTA_DL_EXTKEY               .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_DL_EXTKEY               .
CONTROLS: TCTRL_ZONTA_DL_EXTKEY
            TYPE TABLEVIEW USING SCREEN '9001'.
*...processing: ZONTA_OBJ_DL....................................*
DATA:  BEGIN OF STATUS_ZONTA_OBJ_DL                  .   "state vector
         INCLUDE STRUCTURE VIMSTATUS.
DATA:  END OF STATUS_ZONTA_OBJ_DL                  .
CONTROLS: TCTRL_ZONTA_OBJ_DL
            TYPE TABLEVIEW USING SCREEN '0002'.
*.........table declarations:.................................*
TABLES: *ZONTA_CUST_DL                 .
TABLES: *ZONTA_CUST_DLEXT              .
TABLES: *ZONTA_DATA_LAKE               .
TABLES: *ZONTA_DL_ALIAS                .
TABLES: *ZONTA_DL_COLUMNS              .
TABLES: *ZONTA_DL_EXTFILT              .
TABLES: *ZONTA_DL_EXTKEY               .
TABLES: *ZONTA_OBJ_DL                  .
TABLES: ZONTA_CUST_DL                  .
TABLES: ZONTA_CUST_DLEXT               .
TABLES: ZONTA_DATA_LAKE                .
TABLES: ZONTA_DL_ALIAS                 .
TABLES: ZONTA_DL_COLUMNS               .
TABLES: ZONTA_DL_EXTFILT               .
TABLES: ZONTA_DL_EXTKEY                .
TABLES: ZONTA_OBJ_DL                   .

* general table data declarations..............
  INCLUDE LSVIMTDT                                .
