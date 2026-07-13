**********************************************************************

* NOTE:
* SI HAS COPIADO ESTA CLASE PARA RELLENAR TU BASE DE DATOS
* ASEGURATE DE CAMBIAR EL NOMBRE DE MI BASE DE DATOS
* SUSTITUYENDO TODOS LOS Z10_EMPLOY POR LA TUYA
* Líneas 34, 39 y 143       ¡GRACIAS!

**********************************************************************
CLASS zcl_12_fill_employee_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_12_fill_employee_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*  INSERT z10_employ FROM @( VALUE #( employee_id = '000001' ) ).
*  INSERT z10_employ FROM @( VALUE #( department_id =
*  '123456789qwertyuiopasdfghjklñzxcvbnm123456789qwertyuiopasdfghjklñzxcvbnm' ) ).
*  out->write( |DB table fillied with one entry| ).


    DELETE FROM z12_employ.

    IF sy-subrc = 0 OR sy-dbcnt = 0.


      DATA lt_employees TYPE TABLE OF z12_employ.

      lt_employees = VALUE #(
        ( employee_id = '000001' first_name = 'Antonio' last_name = 'Ramírez'
          birth_date = '19900115' entry_date = '20240101'
          department_id = 'SALE'
          annual_salary = '35000.00' currency_code = 'EUR' )

        ( employee_id = '000002' first_name = 'María' last_name = 'García'
          birth_date = '19920520' entry_date = '20240201'
          department_id = 'SALE'
          annual_salary = '32000.00' currency_code = 'EUR' )

        ( employee_id = '000003' first_name = 'Juan' last_name = 'López'
          birth_date = '19881210' entry_date = '20230315'
          department_id = 'ADMN'
          annual_salary = '41000.00' currency_code = 'EUR' )

        ( employee_id = '000004' first_name = 'Laura' last_name = 'Martín'
          birth_date = '19960418' entry_date = '20240510'
          department_id = 'ADMN'
          annual_salary = '36000.00' currency_code = 'EUR' )

        ( employee_id = '000005' first_name = 'Carlos' last_name = 'Sánchez'
          birth_date = '19870703' entry_date = '20220110'
          department_id = 'PROD'
          annual_salary = '39000.00' currency_code = 'EUR' )

        ( employee_id = '000006' first_name = 'Ana' last_name = 'Ruiz'
          birth_date = '19931122' entry_date = '20240304'
          department_id = 'PROD'
          annual_salary = '34000.00' currency_code = 'EUR' )

        ( employee_id = '000007' first_name = 'Pedro' last_name = 'Fernández'
          birth_date = '19910509' entry_date = '20230601'
          department_id = 'HR'
          annual_salary = '43000.00' currency_code = 'EUR' )

        ( employee_id = '000008' first_name = 'Lucía' last_name = 'Navarro'
          birth_date = '19980814' entry_date = '20240408'
          department_id = 'HR'
          annual_salary = '31000.00' currency_code = 'EUR' )

        ( employee_id = '000009' first_name = 'David' last_name = 'Moreno'
          birth_date = '19890311' entry_date = '20221001'
          department_id = 'IT'
          annual_salary = '47000.00' currency_code = 'EUR' )

        ( employee_id = '000010' first_name = 'Sara' last_name = 'Torres'
          birth_date = '19951219' entry_date = '20240115'
          department_id = 'SALE'
          annual_salary = '33500.00' currency_code = 'EUR' )

        ( employee_id = '000011' first_name = 'Miguel' last_name = 'Gil'
          birth_date = '19861001' entry_date = '20210503'
          department_id = 'FIN'
          annual_salary = '52000.00' currency_code = 'EUR' )

        ( employee_id = '000012' first_name = 'Elena' last_name = 'Castro'
          birth_date = '19970227' entry_date = '20240601'
          department_id = 'HR'
          annual_salary = '32500.00' currency_code = 'EUR' )

        ( employee_id = '000013' first_name = 'Pablo' last_name = 'Ortega'
          birth_date = '19940112' entry_date = '20230715'
          department_id = 'IT'
          annual_salary = '44500.00' currency_code = 'EUR' )

        ( employee_id = '000014' first_name = 'Carmen' last_name = 'Vega'
          birth_date = '19990909' entry_date = '20240520'
          department_id = 'SALE'
          annual_salary = '33000.00' currency_code = 'EUR' )

        ( employee_id = '000015' first_name = 'Javier' last_name = 'Romero'
          birth_date = '19851117' entry_date = '20200901'
          department_id = 'FIN'
          annual_salary = '55000.00' currency_code = 'EUR' )

        ( employee_id = '000016' first_name = 'Patricia' last_name = 'Molina'
          birth_date = '19930308' entry_date = '20230210'
          department_id = 'HR'
          annual_salary = '34500.00' currency_code = 'EUR' )

        ( employee_id = '000017' first_name = 'Alberto' last_name = 'Herrera'
          birth_date = '19900630' entry_date = '20231106'
          department_id = 'IT'
          annual_salary = '45500.00' currency_code = 'EUR' )

        ( employee_id = '000018' first_name = 'Marta' last_name = 'Flores'
          birth_date = '19971005' entry_date = '20240415'
          department_id = 'SALE'
          annual_salary = '33800.00' currency_code = 'EUR' )

        ( employee_id = '000019' first_name = 'Raúl' last_name = 'Jiménez'
          birth_date = '19880228' entry_date = '20210801'
          department_id = 'FIN'
          annual_salary = '50000.00' currency_code = 'EUR' )

        ( employee_id = '000020' first_name = 'Natalia' last_name = 'Iglesias'
          birth_date = '19960116' entry_date = '20240120'
          department_id = 'IT'
          annual_salary = '37000.00' currency_code = 'EUR' )
      ).

      INSERT z12_employ FROM TABLE @lt_employees.

      IF sy-subrc = 0.
        COMMIT WORK.
*      WRITE: / '20 empleados insertados correctamente'.
        out->write( |DB table fillied successfully| ).
      ELSE.
        ROLLBACK WORK.
*      WRITE: / 'Error al insertar los empleados'.
        out->write( |DB table error filling fields| ).
      ENDIF.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
