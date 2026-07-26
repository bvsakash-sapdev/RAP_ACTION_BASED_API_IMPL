CLASS zcl_akai_expense_query DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider.

ENDCLASS.

CLASS zcl_akai_expense_query IMPLEMENTATION.

  METHOD if_rap_query_provider~select.

    DATA lt_result TYPE TABLE OF zakai_expense_api.

    APPEND VALUE #(
      RequestID = '00000000000000000000000000000001'
    ) TO lt_result.

    io_response->set_data( lt_result ).

  ENDMETHOD.

ENDCLASS.
