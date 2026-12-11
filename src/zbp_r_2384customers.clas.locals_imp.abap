CLASS lhc_zr_2384customers DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS:
      get_global_authorizations FOR GLOBAL AUTHORIZATION
        IMPORTING
        REQUEST requested_authorizations FOR Customers
        RESULT result,
      setCustomerID FOR DETERMINE ON MODIFY
       keys FOR Customers~setCustomerID,
      validateCustomerName FOR VALIDATE ON SAVE
       keys FOR Customers~validateCustomerName,
      validateEmail FOR VALIDATE ON SAVE
       keys FOR Customers~validateEmail.

ENDCLASS.

CLASS lhc_zr_2384customers IMPLEMENTATION.
  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD setCustomerID.
    " Last customer number stored in the database table
    SELECT SINGLE FROM z2384customers
      FIELDS MAX( customer_id )
      INTO @DATA(lv_max_customer_id).

    IF sy-subrc <> 0 OR lv_max_customer_id IS INITIAL.
      lv_max_customer_id = 0.
    ENDIF.

    " EML: set CustomerID on the new instances
    MODIFY ENTITIES OF zr_2384customers IN LOCAL MODE
      ENTITY Customers
        UPDATE FIELDS ( CustomerID )
        WITH VALUE #( FOR key IN keys
                      ( %tky       = key-%tky
                        CustomerID = lv_max_customer_id + 1 ) ).
  ENDMETHOD.

  METHOD validateCustomerName.
    READ ENTITIES OF zr_2384customers IN LOCAL MODE
         ENTITY Customers
         FIELDS ( Name )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_customers).

    LOOP AT lt_customers INTO DATA(ls_customer).
      APPEND VALUE #( %tky        = ls_customer-%tky
                      %state_area = 'VALIDATE_NAME' )
             TO reported-customers.

      IF ls_customer-Name IS NOT INITIAL.
        CONTINUE.
      ENDIF.

      APPEND VALUE #( %tky = ls_customer-%tky ) TO failed-customers.

      APPEND VALUE #( %tky          = ls_customer-%tky
                      %state_area   = 'VALIDATE_NAME'
                      %element-Name = if_abap_behv=>mk-on
                      %msg          = new_message( id       = 'Z2384_CUSTOMER_MSG'
                                                   number   = '001'
                                                   severity = if_abap_behv_message=>severity-error ) )
             TO reported-customers.
    ENDLOOP.
  ENDMETHOD.

  METHOD validateEmail.
    READ ENTITIES OF zr_2384customers IN LOCAL MODE
         ENTITY Customers
         FIELDS ( EmailAddress )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_customers).

    LOOP AT lt_customers INTO DATA(ls_customer).
      APPEND VALUE #( %tky        = ls_customer-%tky
                      %state_area = 'VALIDATE_EMAIL' )
             TO reported-customers.

      " Validate that the email address is not empty
      IF ls_customer-EmailAddress IS INITIAL.
        APPEND VALUE #( %tky = ls_customer-%tky ) TO failed-customers.

        APPEND VALUE #( %tky                  = ls_customer-%tky
                        %state_area           = 'VALIDATE_EMAIL'
                        %element-EmailAddress = if_abap_behv=>mk-on
                        %msg                  = new_message( id       = 'Z2384_CUSTOMER_MSG'
                                                             number   = '002'
                                                             severity = if_abap_behv_message=>severity-error ) )
               TO reported-customers.
        CONTINUE.
      ENDIF.

      " Validate that the email address follows the correct format
      FIND REGEX '^[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+([.][A-Za-z0-9-]+)*[.][A-Za-z]{2,}$'
        IN ls_customer-EmailAddress.

      IF sy-subrc = 0.
        CONTINUE.
      ENDIF.

      APPEND VALUE #( %tky = ls_customer-%tky ) TO failed-customers.

      APPEND VALUE #( %tky                  = ls_customer-%tky
                      %state_area           = 'VALIDATE_EMAIL'
                      %element-EmailAddress = if_abap_behv=>mk-on
                      %msg                  = new_message( id       = 'Z2384_CUSTOMER_MSG'
                                                           number   = '003'
                                                           severity = if_abap_behv_message=>severity-error ) )
             TO reported-customers.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.

