CLASS zcl_2384_updstat DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_2384_updstat IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA status_table TYPE HASHED TABLE OF z2384claimstat WITH UNIQUE KEY client language status.

    TRY.
        status_table = VALUE #( client     = sy-mandt
                                language   = 'E'
                                created_by = cl_abap_context_info=>get_user_technical_name( )
                                created_at = cl_abap_context_info=>get_system_date( )
                                ( status      = 'P'
                                  description = 'In Progress' )
                                ( status      = 'N'
                                  description = 'New' )
                                ( status      = 'A'
                                  description = 'Approved' )
                                ( status      = 'R'
                                  description = 'Rejected' )
                                ( status      = 'C'
                                  description = 'Closed' ) ).

        MODIFY z2384claimstat FROM TABLE @status_table.

        out->write( 'z2384claimstat updated successfully.' ).
        out->write( |Number of records updated: { lines( status_table ) }| ).

      CATCH cx_sy_open_sql_db INTO DATA(lx_sql).
        " Handle the exception, e.g., log the error
        out->write( lx_sql->get_text( ) ).
        out->write( 'Error occurred while updating z2384claimstat.' ).
    ENDTRY.
  ENDMETHOD.
ENDCLASS.

