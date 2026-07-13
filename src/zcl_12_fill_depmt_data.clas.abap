CLASS zcl_12_fill_depmt_data DEFINITION
  PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zcl_12_fill_depmt_data IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

    " 1) Insertar departamentos (jefe y asistente son empleados existentes 000001-000018)
    DELETE FROM z12depment.

MODIFY z12depment FROM TABLE @( VALUE #(
  ( client = sy-mandt id = 'SALE' description = 'Sales and Distribution'
    department_head = '000001' department_assistant = '000002' )
  ( client = sy-mandt id = 'ADMN' description = 'Administration'
    department_head = '000003' department_assistant = '000004' )
  ( client = sy-mandt id = 'PROD' description = 'Production'
    department_head = '000005' department_assistant = '000006' )
  ( client = sy-mandt id = 'HR'   description = 'Human Resources'
    department_head = '000007' department_assistant = '000008' )
  ( client = sy-mandt id = 'IT'   description = 'Information Technology'
    department_head = '000009' department_assistant = '000017' )
  ( client = sy-mandt id = 'FIN'  description = 'Finance'
    department_head = '000015' department_assistant = '000011' )
) ).

*    " 2) Repartir los 18 empleados entre los 4 departamentos
*    SELECT employee_id FROM z07employ INTO TABLE @DATA(lt_emp).
*
*    LOOP AT lt_emp INTO DATA(ls_emp).
*      DATA(lv_dept) = SWITCH string(
*        ls_emp-employee_id+5(1)
*        WHEN '1' OR '5' OR '9' THEN 'SALE'
*        WHEN '2' OR '6' OR '0' THEN 'ADMN'
*        WHEN '3' OR '7'        THEN 'PROD'
*        ELSE 'HR' ).
*
*      UPDATE z07employ
*        SET department_id = @lv_dept
*        WHERE employee_id = @ls_emp-employee_id.
*    ENDLOOP.

    COMMIT WORK AND WAIT.

    " 3) Verificar
    SELECT COUNT(*) FROM z12depment INTO @DATA(lv_dep).
    SELECT COUNT(*) FROM z12_employ WHERE department_id <> '' INTO @DATA(lv_emp).

    out->write( |Departamentos insertados: { lv_dep }| ).
    out->write( |Empleados con departamento: { lv_emp }| ).

  ENDMETHOD.
ENDCLASS.
