using { customerSupportSrv } from '../../srv/service.cds';

annotate customerSupportSrv.CustomerMessages with @UI.HeaderInfo: {
  TypeName: 'Customer Message',
  TypeNamePlural: 'Customer Messages',
  Title: { Value: titleInEnglish }
};
annotate customerSupportSrv.CustomerMessages with {
  ID @UI.Hidden
};
annotate customerSupportSrv.CustomerMessages with @UI.Identification: [{ Value: titleInEnglish }];
annotate customerSupportSrv.CustomerMessages with {
  titleInEnglish @Common.Label: 'Title in English';
  customerName @Common.Label: 'Customer Name';
  productName @Common.Label: 'Product Name';
  summaryInEnglish @Common.Label: 'Summary in English';
  messageUrgency @Common.Label: 'Message Urgency';
  messageCategory @Common.Label: 'Message Category';
  fullMessageInEnglish @Common.Label: 'Full Message in English';
  suggestedResponseInEnglish @Common.Label: 'Suggested Response in English';
  suggestedResponseInCustomerLanguage @Common.Label: 'Suggested Response in Customer Language';
  serviceOrder @Common.Label: 'Service Order';
  customerMessageAttachments @Common.Label: 'Attachments'
};
annotate customerSupportSrv.CustomerMessages with {
  ID @Common.Text: { $value: titleInEnglish, ![@UI.TextArrangement]: #TextOnly };
  messageUrgency @Common.Text : { $value: messageUrgency.name, ![@UI.TextArrangement]: #TextOnly };
};
annotate customerSupportSrv.CustomerMessages with {
  messageUrgency @Common.ValueListWithFixedValues;
};
annotate customerSupportSrv.CustomerMessages with @UI.SelectionFields: [
  titleInEnglish,
  messageUrgency_code
];
annotate customerSupportSrv.CustomerMessages with @UI.LineItem : [
    { $Type: 'UI.DataField', Value: titleInEnglish },
    { $Type: 'UI.DataField', Value: customerName },
    { $Type: 'UI.DataField', Value: productName },
    { $Type: 'UI.DataField', Value: summaryInEnglish },
    { $Type: 'UI.DataField', Value: messageUrgency_code }
];
annotate customerSupportSrv.CustomerMessages with @UI.FieldGroup #formSection1: {
  $Type: 'UI.FieldGroupType', Data: [
    { $Type: 'UI.DataField', Value: titleInEnglish },
    { $Type: 'UI.DataField', Value: customerName },
    { $Type: 'UI.DataField', Value: productName },
    { $Type: 'UI.DataField', Value: summaryInEnglish },
    { $Type: 'UI.DataField', Value: messageUrgency_code },
    { $Type: 'UI.DataField', Value: messageCategory },
    { $Type: 'UI.DataField', Value: fullMessageInEnglish },
    { $Type: 'UI.DataField', Value: suggestedResponseInEnglish },
    { $Type: 'UI.DataField', Value: suggestedResponseInCustomerLanguage },
    { $Type: 'UI.DataField', Value: serviceOrder }

  ]
};


annotate customerSupportSrv.attachment with @UI.LineItem #tableSection1: [
    { $Type: 'UI.DataField', Value: fileName },
    { $Type: 'UI.DataField', Value: fileType },
    { $Type: 'UI.DataField', Value: fileSize }

  ];


annotate customerSupportSrv.CustomerMessages with @UI.FieldGroup #headerSection1: {
  $Type: 'UI.FieldGroupType', Data: [
    { $Type: 'UI.DataField', Value: titleInEnglish },
    { $Type: 'UI.DataField', Value: customerName },
    { $Type: 'UI.DataField', Value: productName }

  ]
};


annotate customerSupportSrv.CustomerMessages with @UI.Facets: [
  {
    $Type: 'UI.CollectionFacet',
    ID: 'tab1',
    Label: 'General Information',
    Facets: [
      { $Type: 'UI.ReferenceFacet', ID: 'formSection1', Label: 'General Information', Target: '@UI.FieldGroup#formSection1' } ]
  },
  {
    $Type: 'UI.CollectionFacet',
    ID: 'tab2',
    Label: 'Attachments',
    Facets: [
      { $Type: 'UI.ReferenceFacet', ID: 'tableSection1', Label: 'Attachments', Target: 'customerMessageAttachments/@UI.LineItem#tableSection1' } ]
  }
];
annotate customerSupportSrv.CustomerMessages with @UI.HeaderFacets: [
{ $Type: 'UI.ReferenceFacet', ID: 'headerSection1', Label: 'Customer Message Overview', Target: '@UI.FieldGroup#headerSection1' }
];
annotate customerSupportSrv.attachment with {
  customerMessages @Common.ValueList: {
    CollectionPath: 'CustomerMessages',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: customerMessages_ID,
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'titleInEnglish'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'customerName'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'productName'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'summaryInEnglish'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'messageUrgency_code'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'messageCategory'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'fullMessageInEnglish'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'suggestedResponseInEnglish'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'suggestedResponseInCustomerLanguage'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'serviceOrder'
      },
    ],
  }
};
annotate customerSupportSrv.attachment with @UI.HeaderInfo: {
  TypeName: 'Attachment',
  TypeNamePlural: 'Attachments',
  Title: { Value: fileName }
};
annotate customerSupportSrv.attachment with {
  ID @UI.Hidden
};
annotate customerSupportSrv.attachment with @UI.Identification: [{ Value: fileName }];
annotate customerSupportSrv.attachment with {
  fileName @Common.Label: 'File Name';
  fileType @Common.Label: 'File Type';
  fileSize @Common.Label: 'File Size';
  customerMessages @Common.Label: 'Customer Message'
};
annotate customerSupportSrv.attachment with {
  ID @Common.Text: { $value: fileName, ![@UI.TextArrangement]: #TextOnly };
  customerMessages @Common.Text: { $value: customerMessages.titleInEnglish, ![@UI.TextArrangement]: #TextOnly };
};
annotate customerSupportSrv.attachment with @UI.SelectionFields: [
  customerMessages_ID
];
annotate customerSupportSrv.attachment with @UI.LineItem: [
    { $Type: 'UI.DataField', Value: ID },
    { $Type: 'UI.DataField', Value: fileName },
    { $Type: 'UI.DataField', Value: fileType },
    { $Type: 'UI.DataField', Value: fileSize }
];
annotate customerSupportSrv.attachment with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
    { $Type: 'UI.DataField', Value: ID },
    { $Type: 'UI.DataField', Value: fileName },
    { $Type: 'UI.DataField', Value: fileType },
    { $Type: 'UI.DataField', Value: fileSize }
]};
annotate customerSupportSrv.attachment with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];