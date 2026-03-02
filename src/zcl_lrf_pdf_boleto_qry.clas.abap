CLASS zcl_lrf_pdf_boleto_qry DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_rap_query_provider .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_lrf_pdf_boleto_qry IMPLEMENTATION.


  METHOD if_rap_query_provider~select.

    CONSTANTS: lc_entity_boleto TYPE string VALUE 'ZC_LRF_BOLETO_PDF_QUERY',
               lc_form_name     TYPE fpname VALUE 'ZAF_LRF_BOLETO'.

    CONSTANTS: BEGIN OF lc_somu_keys,
                 company_code TYPE string VALUE 'CompanyCode',
                 accdoc       TYPE string VALUE 'AccDoc',
                 fiscaleyar   TYPE string VALUE 'Fiscal Year',
                 item         TYPE string VALUE 'AccDocItm',
               END OF lc_somu_keys.

    CONSTANTS: BEGIN OF lc_file_param,
                 file_prefix TYPE string VALUE 'Boleto_',
                 extension   TYPE string VALUE '.pdf',
                 type        TYPE string VALUE 'PDF',
                 mime_type   TYPE string VALUE 'application/pdf',
               END OF lc_file_param.

    DATA: BEGIN OF ls_param,
            CompanyCode TYPE bukrs,
            AccDoc      TYPE belnr_d,
            FiscalYear  TYPE gjahr,
            AccDocItm   TYPE buzei,
          END OF   ls_param.

    DATA: lt_result TYPE STANDARD TABLE OF zc_lrf_boleto_pdf_query WITH EMPTY KEY.

    IF io_request->is_data_requested( ) = abap_false.
      RETURN.
    ENDIF.

    DATA(lv_entity_id) = io_request->get_entity_id( ).

    CASE lv_entity_id.
      WHEN lc_entity_boleto.

        "Available only in S/4 On Premisse
*        TRY.
*
*            LOOP AT io_request->get_filter( )->get_as_ranges( ) ASSIGNING FIELD-SYMBOL(<lfs_range>).
*              DATA(lv_param_val) = |ls_param-{ <lfs_range>-name }|.
*              ASSIGN (lv_param_val) TO FIELD-SYMBOL(<lfs_param_val>).
*              IF sy-subrc IS NOT INITIAL.
*                "Message Error
*              ENDIF.
*
*              TRY.
*
*                  <lfs_param_val> = <lfs_range>-range[ 1 ]-low.
*
*                CATCH cx_sy_itab_line_not_found.
*                CATCH cx_root.
*
*              ENDTRY.
*            ENDLOOP.
*
*          CATCH cx_rap_query_filter_no_range.
*          CATCH cx_root.
*
*            RETURN.
*
*        ENDTRY.
*
*        "Generate PDF via SOMU Form Service
*
*        TRY.
*
*            DATA(lt_somu_keys) = VALUE cl_somu_form_services=>ty_gt_key(
*            ( name =  lc_somu_keys-company_code value = ls_param-companycode )
*            ( name =  lc_somu_keys-accdoc value = ls_param-accdoc )
*            ( name =  lc_somu_keys-fiscaleyar value = ls_param-fiscalyear )
*            ( name =  lc_somu_keys-item value = ls_param-accdocitm ) ).
*
*            DATA: lo_somu_form_service TYPE REF TO cl_somu_form_services,
*                  lv_file_content      TYPE xstring.
*
*            lo_somu_form_services = cl_somu_form_services=>get_instance( ).
*
*            WAIT UP TO 5 SECONDS.
*
*            lo_somu_form_service->get_document( EXPORTING
*                                                  iv_form_name = lc_form_name
*                                                  it_key       = lt_somu_keys
*                                                IMPORTING
*                                                   ev_content = lv_file_content ).
*
*            IF lv_file_content IS INITIAL.
*              "Message Error
*            ENDIF.
*
*          CATCH cx_somu_error.
*
*        ENDTRY.
*
*        APPEND VALUE #( CompanyCode = ls_param-companycode
*                        AccDoc      = ls_param-accdoc
*                        FiscalYear   = ls_param-fiscalyear
*                        AccDocItm   = ls_param-accdocitm
*                        FileContent = lv_file_content
*                        FileName    = lc_file_param-file_prefix && ls_param-accdoc &&
*                                      '_' && ls_param-accdocitm &&
*                                      lc_file_param-extension
*                        FileType    = lc_file_param-type
*                        MimeType    = lc_file_param-mime_type ) TO lt_result.
*
*        io_response->set_total_number_of_records( 1 ).
*        io_response->set_data( lt_result ).
*
*      WHEN OTHERS.

    ENDCASE.


  ENDMETHOD.
ENDCLASS.
