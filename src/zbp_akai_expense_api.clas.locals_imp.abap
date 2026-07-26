CLASS lhc_ExpenseApi DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR ExpenseApi RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ ExpenseApi RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK ExpenseApi.

    METHODS SimulateApproval FOR MODIFY
      IMPORTING keys FOR ACTION ExpenseApi~SimulateApproval RESULT result.

ENDCLASS.

CLASS lhc_ExpenseApi IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD SimulateApproval.
      " %param contains the JSON object supplied as the RAP action parameter.
    LOOP AT keys ASSIGNING FIELD-SYMBOL(<action_request>).
      DATA(ls_input)  = CORRESPONDING zAKAi_expense_input( <action_request>-%param ).
      DATA(ls_output) = zakacl_expense_rule_engine=>check_expense( ls_input ).

      " %param becomes the action response payload in OData V4.
      APPEND VALUE #( %cid   = <action_request>-%cid
                      %param = ls_output ) TO result.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZAKAI_EXPENSE_API DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZAKAI_EXPENSE_API IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
