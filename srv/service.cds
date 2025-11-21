using { customerSupport } from '../db/schema.cds';

service customerSupportSrv {
  @odata.draft.enabled
  entity CustomerMessages as projection on customerSupport.CustomerMessages;
}