CLASS lhc_zr_2384invoices DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
              IMPORTING
              REQUEST requested_authorizations FOR Invoices
              RESULT result.
    METHODS setInvoiceID FOR DETERMINE ON MODIFY
             keys FOR Invoices~setInvoiceID.
    METHODS validateCustomerId FOR VALIDATE ON SAVE
             keys FOR Invoices~validateCustomerId.
    METHODS validateAmountCurrency FOR VALIDATE ON SAVE
             keys FOR Invoices~validateAmountCurrency.
ENDCLASS.


CLASS lhc_zr_2384invoices IMPLEMENTATION.
  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD setInvoiceID.
    SELECT SINGLE MAX( invoice_id ) FROM z2384invoices INTO @DATA(lv_max_invoice_id).

    IF sy-subrc <> 0 OR lv_max_invoice_id IS INITIAL.
      lv_max_invoice_id = 0.
    ENDIF.

    " EML: set InvoiceID on the new instances
    MODIFY ENTITIES OF zr_2384invoices IN LOCAL MODE
           ENTITY Invoices
           UPDATE FIELDS ( InvoiceID )
           WITH VALUE #( FOR key IN keys
                         ( %tky      = key-%tky
                           InvoiceID = lv_max_invoice_id + 1 ) ).
  ENDMETHOD.

  METHOD validateCustomerId.
    READ ENTITIES OF zr_2384invoices IN LOCAL MODE
         ENTITY Invoices
         FIELDS ( CustomerID )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_customers).

    LOOP AT lt_customers INTO DATA(ls_customer).
      APPEND VALUE #( %tky        = ls_customer-%tky
                      %state_area = 'VALIDATE_CUSTOMER_ID' )
             TO reported-invoices.

      IF ls_customer-CustomerID IS NOT INITIAL.
        CONTINUE.
      ENDIF.

      APPEND VALUE #( %tky = ls_customer-%tky ) TO failed-invoices.

      APPEND VALUE #( %tky                = ls_customer-%tky
                      %state_area         = 'VALIDATE_CUSTOMER_ID'
                      %element-CustomerID = if_abap_behv=>mk-on
                      %msg                = new_message( id       = 'Z2384_INVOICE_MSG'
                                                         number   = '001'
                                                         severity = if_abap_behv_message=>severity-error ) )
             TO reported-invoices.
    ENDLOOP.
  ENDMETHOD.

  METHOD validateAmountCurrency.
    READ ENTITIES OF zr_2384invoices IN LOCAL MODE
         ENTITY Invoices
         FIELDS ( Amount Currency )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_amounts).

    LOOP AT lt_amounts INTO DATA(ls_amount).
      APPEND VALUE #( %tky        = ls_amount-%tky
                      %state_area = 'VALIDATE_AMOUNT_CURRENCY' )
             TO reported-invoices.

      IF ls_amount-Amount > 0 AND ls_amount-Currency IS NOT INITIAL.
        CONTINUE.
      ENDIF.

      IF ls_amount-Amount <= 0.
        APPEND VALUE #( %tky = ls_amount-%tky ) TO failed-invoices.
        APPEND VALUE #( %tky            = ls_amount-%tky
                        %state_area     = 'VALIDATE_AMOUNT_CURRENCY'
                        %element-Amount = if_abap_behv=>mk-on
                        %msg            = new_message( id       = 'Z2384_INVOICE_MSG'
                                                       number   = '002'
                                                       severity = if_abap_behv_message=>severity-error ) )
               TO reported-invoices.
      ENDIF.

      IF ls_amount-Currency IS INITIAL.
        APPEND VALUE #( %tky = ls_amount-%tky ) TO failed-invoices.
        APPEND VALUE #( %tky              = ls_amount-%tky
                        %state_area       = 'VALIDATE_AMOUNT_CURRENCY'
                        %element-Currency = if_abap_behv=>mk-on
                        %msg              = new_message( id       = 'Z2384_INVOICE_MSG'
                                                         number   = '003'
                                                         severity = if_abap_behv_message=>severity-error ) )
               TO reported-invoices.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
