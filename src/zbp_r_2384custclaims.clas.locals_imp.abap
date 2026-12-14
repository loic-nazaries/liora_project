CLASS lhc_zr_2384custclaims DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
              IMPORTING
                 REQUEST requested_authorizations FOR Claims
              RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR Claims RESULT result.
    METHODS setClaimID FOR DETERMINE ON MODIFY
                  keys FOR Claims~setClaimID.
    METHODS setCustomerName FOR DETERMINE ON SAVE
      keys FOR Claims~setCustomerName.
    METHODS setCustomerID FOR DETERMINE ON SAVE
      keys FOR Claims~setCustomerID.
    METHODS validateReasonStatus FOR VALIDATE ON SAVE
      keys FOR Claims~validateReasonStatus.
    METHODS validateInvoiceID FOR VALIDATE ON SAVE
      keys FOR Claims~validateInvoiceID.
ENDCLASS.


CLASS lhc_zr_2384custclaims IMPLEMENTATION.
  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD get_instance_features.
    DATA lt_saved TYPE SORTED TABLE OF z2384custclaims WITH UNIQUE KEY client claim_uuid.

    IF keys IS NOT INITIAL.
      SELECT claim_uuid FROM z2384custclaims
        FOR ALL ENTRIES IN @keys
        WHERE claim_uuid = @keys-ClaimUUID
        INTO CORRESPONDING FIELDS OF TABLE @lt_saved.
    ENDIF.

    " Editable only while the claim has never been saved (creation); read-only afterwards
    result = VALUE #( FOR key IN keys
                      ( %tky                       = key-%tky
                        %features-%field-InvoiceID = COND #( WHEN line_exists( lt_saved[ claim_uuid = key-ClaimUUID ] )
                                                             THEN if_abap_behv=>fc-f-read_only
                                                             ELSE if_abap_behv=>fc-f-unrestricted ) ) ).
  ENDMETHOD.

  METHOD setClaimID.
    SELECT SINGLE MAX( claim_id ) FROM z2384custclaims INTO @DATA(lv_max_claim_id).

    IF sy-subrc <> 0 OR lv_max_claim_id IS INITIAL.
      lv_max_claim_id = 0.
    ENDIF.

    MODIFY ENTITIES OF zr_2384custclaims IN LOCAL MODE
           ENTITY Claims
           UPDATE FIELDS ( ClaimID )
           WITH VALUE #( FOR key IN keys
                         ( %tky    = key-%tky
                           ClaimID = lv_max_claim_id + 1 ) ).
  ENDMETHOD.

  METHOD setCustomerName.
    READ ENTITIES OF zr_2384custclaims IN LOCAL MODE
         ENTITY Claims
         FIELDS ( CustomerID )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_claims).

    LOOP AT lt_claims INTO DATA(ls_claim).
      SELECT SINGLE name FROM z2384customers
        WHERE customer_id = @ls_claim-CustomerID
        INTO @DATA(lv_name).

      IF sy-subrc <> 0.
        APPEND VALUE #( %tky                = ls_claim-%tky
                        %element-CustomerID = if_abap_behv=>mk-on
                        %msg                = new_message( id       = 'Z2384_CLAIM_MSG'
                                                           number   = '001'
                                                           severity = if_abap_behv_message=>severity-error ) )
               TO reported-claims.
        CONTINUE.
      ENDIF.

      MODIFY ENTITIES OF zr_2384custclaims IN LOCAL MODE
             ENTITY Claims
             UPDATE FIELDS ( CustomerName )
             WITH VALUE #( ( %tky         = ls_claim-%tky
                             CustomerName = lv_name ) ).
    ENDLOOP.
  ENDMETHOD.

  METHOD setCustomerID.
    READ ENTITIES OF zr_2384custclaims IN LOCAL MODE
         ENTITY Claims
         FIELDS ( InvoiceID )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_claims).

    LOOP AT lt_claims INTO DATA(ls_claim).
      SELECT SINGLE customer_id FROM z2384invoices
        WHERE invoice_id = @ls_claim-InvoiceID
        INTO @DATA(lv_customer_id).

      IF sy-subrc <> 0.
        APPEND VALUE #( %tky               = ls_claim-%tky
                        %element-InvoiceID = if_abap_behv=>mk-on
                        %msg               = new_message( id       = 'Z2384_CLAIM_MSG'
                                                          number   = '002'
                                                          severity = if_abap_behv_message=>severity-error ) )
               TO reported-claims.
        CONTINUE.
      ENDIF.

      MODIFY ENTITIES OF zr_2384custclaims IN LOCAL MODE
             ENTITY Claims
             UPDATE FIELDS ( CustomerID )
             WITH VALUE #( ( %tky       = ls_claim-%tky
                             CustomerID = lv_customer_id ) ).
    ENDLOOP.
  ENDMETHOD.

  METHOD validateReasonStatus.
    READ ENTITIES OF zr_2384custclaims IN LOCAL MODE
         ENTITY Claims
         FIELDS ( Reason Status )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_claims).

    LOOP AT lt_claims INTO DATA(ls_claim).
      " 1. Check if the Reason or Status are provided
      IF ls_claim-Reason IS INITIAL OR ls_claim-Status IS INITIAL.
        APPEND VALUE #( %tky = ls_claim-%tky ) TO failed-claims.
        APPEND VALUE #( %tky            = ls_claim-%tky
                        %element-Reason = if_abap_behv=>mk-on
                        %element-Status = if_abap_behv=>mk-on
                        %msg            = new_message( id       = 'Z2384_CLAIM_MSG'
                                                       number   = '003'
                                                       severity = if_abap_behv_message=>severity-error ) )
               TO reported-claims.

      " 2. Check if the Status is one of the allowed values
      ELSEIF     ls_claim-Status <> 'N' AND ls_claim-Status <> 'P'
             AND ls_claim-Status <> 'A' AND ls_claim-Status <> 'R'
             AND ls_claim-Status <> 'C'.
        APPEND VALUE #( %tky = ls_claim-%tky ) TO failed-claims.
        APPEND VALUE #( %tky            = ls_claim-%tky
                        %element-Status = if_abap_behv=>mk-on
                        %msg            = new_message( id       = 'Z2384_CLAIM_MSG'
                                                       number   = '006'
                                                       severity = if_abap_behv_message=>severity-error ) )
               TO reported-claims.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD validateInvoiceID.
    READ ENTITIES OF zr_2384custclaims IN LOCAL MODE
         ENTITY Claims
         FIELDS ( InvoiceID Status ClaimID )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_claims).

    LOOP AT lt_claims INTO DATA(ls_claim).
      SELECT SINGLE invoice_id FROM z2384invoices
        WHERE invoice_id = @ls_claim-InvoiceID
        INTO @DATA(lv_invoice_id).

      IF sy-subrc <> 0 OR lv_invoice_id IS INITIAL.
        " 1. Check if the InvoiceID exists in the z2384invoices table
        APPEND VALUE #( %tky = ls_claim-%tky ) TO failed-claims.
        APPEND VALUE #( %tky = ls_claim-%tky
                        %msg = new_message( id       = 'Z2384_CLAIM_MSG'
                                            number   = '004'
                                            severity = if_abap_behv_message=>severity-error ) )
               TO reported-claims.

      ELSE.
        " 2. Check if another active claim ('N' or 'P') exists for the invoice
        SELECT SINGLE claim_id FROM z2384custclaims
          WHERE invoice_id  = @ls_claim-InvoiceID
            AND claim_id   <> @ls_claim-ClaimID
            AND ( status = 'N' OR status = 'P' )
          " TODO: variable is assigned but never used (ABAP cleaner)
          INTO @DATA(lv_other_claim).

        IF sy-subrc = 0.
          APPEND VALUE #( %tky = ls_claim-%tky ) TO failed-claims.
          APPEND VALUE #( %tky = ls_claim-%tky
                          %msg = new_message( id       = 'Z2384_CLAIM_MSG'
                                              number   = '005'
                                              severity = if_abap_behv_message=>severity-error ) )
                 TO reported-claims.
        ENDIF.
      ENDIF.

    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
