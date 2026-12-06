CLASS lhc_zr_2384custclaims DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
              IMPORTING
                 REQUEST requested_authorizations FOR Claims
              RESULT result.
*    METHODS get_instance_features FOR INSTANCE FEATURES
*      keys REQUEST requested_features FOR Claims RESULT result.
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

*  METHOD get_instance_features.
*    result = VALUE #( FOR key IN keys
*                      ( %tky                       = key-%tky
*                        %features-%field-InvoiceID = if_abap_behv=>fc-f-read_only ) ).
*  ENDMETHOD.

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
                        %msg                = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                                     text     = 'Customer not found' ) )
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
                        %msg               = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                                    text     = 'Invoice not found' ) )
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
      IF ls_claim-Reason IS INITIAL AND ls_claim-Status IS INITIAL.
        APPEND VALUE #( %tky = ls_claim-%tky
                        %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                      text     = 'Reason and Status are mandatory' ) )
               TO reported-claims.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD validateInvoiceID.
    READ ENTITIES OF zr_2384custclaims IN LOCAL MODE
         ENTITY Claims
         FIELDS ( InvoiceID Status )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_claims).

    LOOP AT lt_claims INTO DATA(ls_claim).
      " 1. Check if the InvoiceID exists in the z2384invoices table
      SELECT SINGLE invoice_id FROM z2384invoices
        WHERE invoice_id = @ls_claim-InvoiceID
        INTO @DATA(lv_invoice_id).

      IF sy-subrc <> 0 OR lv_invoice_id IS INITIAL.
        APPEND VALUE #( %tky = ls_claim-%tky
                        %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                      text     = 'Please enter a valid Invoice Number.' ) )
               TO reported-claims.
      ENDIF.

      " 2. Check if the InvoiceID already has a claim with status 'N' or 'P'
      SELECT SINGLE status FROM z2384custclaims
        WHERE invoice_id = @ls_claim-InvoiceID
        INTO @DATA(lv_status).

      IF lv_status = 'N' OR lv_status = 'P'.
        APPEND VALUE #( %tky = ls_claim-%tky
                        %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                      text     = 'A claim already exists for this invoice.' ) )
               TO reported-claims.
      ENDIF.

      " 3. Check if the Status is one of the allowed values
      IF lv_status <> 'N' OR lv_status <> 'P' OR lv_status <> 'A' OR lv_status <> 'R' OR lv_status <> 'C'.
        APPEND VALUE #(
            %tky = ls_claim-%tky
            %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                          text     = 'Invalid status. Allowed values are N, A, P, C, or R.' ) )
               TO reported-claims.
      ENDIF.

    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
