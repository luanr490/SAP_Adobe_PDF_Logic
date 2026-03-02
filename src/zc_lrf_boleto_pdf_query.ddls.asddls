@EndUserText.label: 'Consumption Boleto PDF Query'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_LRF_PDF_BOLETO_QRY'
define custom entity ZC_LRF_BOLETO_PDF_QUERY
{
  @EndUserText.label: 'Company Code'
  key CompanyCode : bukrs;
  
  @EndUserText.label: 'Accounting Document'
  key AccDoc : abap.char(10);
  
  @EndUserText.label: 'Fiscal Year'
  key FiscalYear : abap.char(4);
  
  @EndUserText.label: 'Item'
  key AccDocItm : abap.char(3);
  
  @EndUserText.label: 'File Content (Binary)'
  FileContent : abap.rawstring( 256 );
  
  @EndUserText.label: 'File Name'
  FileName : abap.char( 128 );
  
  @EndUserText.label: 'File Type'
  FileType : abap.char(10);
  
  @Semantics.mimeType: true
  @EndUserText.label: 'File Mime Type'
  MimeType : abap.char(20);
  
  @EndUserText.label: 'Error Message'
  errorMessage : abap.string( 256 );
   
  
  
}
