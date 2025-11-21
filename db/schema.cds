using { sap.common.CodeList } from '@sap/cds/common';

namespace customerSupport;

entity CustomerMessagesMessageUrgencyCodeList : CodeList {
  @Common.Text : { $value: name, ![@UI.TextArrangement]: #TextOnly }
  key code : String(20);
}

entity CustomerMessages {
  key ID: UUID;
  titleInEnglish: String(50) @assert.unique @mandatory;
  customerName: String(50);
  productName: String(50);
  summaryInEnglish: String(255);
  messageUrgency: Association to CustomerMessagesMessageUrgencyCodeList;
  messageCategory: String(50);
  fullMessageInEnglish: String(255);
  suggestedResponseInEnglish: String(255);
  suggestedResponseInCustomerLanguage: String(255);
  serviceOrder: String(50);
  customerMessageAttachments: Composition of many attachment on customerMessageAttachments.customerMessages = $self;
}

entity attachment {
  key ID: UUID;
  fileName: String(100) @assert.unique @mandatory;
  fileType: String(50);
  fileSize: Integer;
  customerMessages: Association to CustomerMessages;
}
