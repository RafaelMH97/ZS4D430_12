CLASS zlcl_data_loader DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun. " Permite ejecutar la clase con F9
ENDCLASS.

CLASS zlcl_data_loader IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.
    DATA: lt_employees   TYPE TABLE OF z12employee,
          ls_employee    TYPE z12employee,
          lt_departments TYPE TABLE OF z12depment,
          ls_department  TYPE z12depment.

    " 1. Preparar Datos de Empleados (10 registros)
    DO 10 TIMES.
      ls_employee-client      = sy-mandt.
      ls_employee-employee_id = |EMP{ sy-index WIDTH = 3 ALIGN = RIGHT PAD = '0' }|.
      ls_employee-first_name  = |Nombre_{ sy-index }|.
      ls_employee-last_name   = |Apellido_{ sy-index }|.
      ls_employee-birth_date  = '19900101'.
      ls_employee-entry_date  = sy-datum.
      ls_employee-department_id = |DEP{ sy-index WIDTH = 2 ALIGN = RIGHT PAD = '0' }|.
      APPEND ls_employee TO lt_employees.
    ENDDO.

    " 2. Preparar Datos de Departamentos (10 registros)
    DO 10 TIMES.
      ls_department-client      = sy-mandt.
      ls_department-id          = |DEP{ sy-index WIDTH = 2 ALIGN = RIGHT PAD = '0' }|.
      ls_department-description = |Depto { ls_department-id }|.

      " Relación: El jefe es el empleado actual, el asistente es el siguiente
      ls_department-department_head      = |EMP{ sy-index WIDTH = 3 ALIGN = RIGHT PAD = '0' }|.

      DATA(lv_ast_idx) = sy-index + 1.
      IF lv_ast_idx > 10. lv_ast_idx = 1. ENDIF.
      ls_department-department_assistant = |EMP{ lv_ast_idx WIDTH = 3 ALIGN = RIGHT PAD = '0' }|.

*      " Campos del include /lrn/s_admin (ajusta nombres si varían)
*      ls_department-crea_user = sy-uname.
*      ls_department-crea_date = sy-datum.
*      ls_department-crea_time = sy-uzeit.
*      ls_department-lchg_user = sy-uname.
*      ls_department-lchg_date = sy-datum.
*      ls_department-lchg_time = sy-uzeit.

      APPEND ls_department TO lt_departments.
    ENDDO.

    " 3. Insertar en la Base de Datos
    DELETE FROM z12employee.
    DELETE FROM z12depment.

    INSERT z12employee FROM TABLE @lt_employees.
    IF sy-subrc = 0.
      out->write( '10 Empleados insertados.' ).
    ENDIF.

    INSERT z12depment FROM TABLE @lt_departments.
    IF sy-subrc = 0.
      out->write( '10 Departamentos insertados.' ).
    ENDIF.

    COMMIT WORK.
  ENDMETHOD.
ENDCLASS.

