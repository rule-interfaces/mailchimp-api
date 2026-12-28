# mailchimp-api

An unofficial interface for the Mailchimp API. Not affiliated with or endorsed by Mailchimp.

Use this package when a program manages audiences, campaigns or reports through the Mailchimp Marketing API.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/mailchimp-api", branch: "main")`
- `.product(name: "Mailchimp API", package: "mailchimp-api")`
- `.product(name: "Mailchimp API HTTP Client", package: "mailchimp-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Mailchimp API Test Support", package: "mailchimp-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Mailchimp API` (library)
- `Mailchimp API HTTP Client` (library)
- `Mailchimp API Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `MailchimpContracts.API`

- `get(_:)`: `GET /3.0/`

### `MailchimpContracts1.AccountExports`

- `list(_:)`: `GET /3.0/account-exports`
- `create(_:)`: `POST /3.0/account-exports`
- `get(exportId:_:)`: `GET /3.0/account-exports/{exportId}`

### `MailchimpContracts1.ActivityFeed`

- `list()`: `GET /3.0/activity-feed`

### `MailchimpContracts1.ActivityFeed.ChimpChatter`

- `list(_:)`: `GET /3.0/activity-feed/chimp-chatter`

### `MailchimpContracts1.Audiences.Contacts`

- `list(audienceId:_:)`: `GET /3.0/audiences/{audienceId}/contacts`
- `create(audienceId:_:_:)`: `POST /3.0/audiences/{audienceId}/contacts`
- `get(audienceId:contactId:_:)`: `GET /3.0/audiences/{audienceId}/contacts/{contactId}`
- `update(audienceId:contactId:_:_:)`: `PATCH /3.0/audiences/{audienceId}/contacts/{contactId}`
- `delete(audienceId:contactId:)`: `DELETE /3.0/audiences/{audienceId}/contacts/{contactId}`

### `MailchimpContracts1.Audiences.Contacts.Actions.Archive`

- `create(audienceId:contactId:)`: `POST /3.0/audiences/{audienceId}/contacts/{contactId}/actions/archive`

### `MailchimpContracts1.Audiences.Contacts.Actions.Forget`

- `create(audienceId:contactId:)`: `POST /3.0/audiences/{audienceId}/contacts/{contactId}/actions/forget`

### `MailchimpContracts1.AuthorizedApps`

- `list(_:)`: `GET /3.0/authorized-apps`
- `get(appId:_:)`: `GET /3.0/authorized-apps/{appId}`

### `MailchimpContracts1.Automations`

- `list(_:)`: `GET /3.0/automations`
- `create(_:)`: `POST /3.0/automations`
- `get(workflowId:_:)`: `GET /3.0/automations/{workflowId}`

### `MailchimpContracts1.Automations.Actions.Archive`

- `create(workflowId:)`: `POST /3.0/automations/{workflowId}/actions/archive`

### `MailchimpContracts1.Automations.Actions.PauseAllEmails`

- `create(workflowId:)`: `POST /3.0/automations/{workflowId}/actions/pause-all-emails`

### `MailchimpContracts1.Automations.Actions.StartAllEmails`

- `create(workflowId:)`: `POST /3.0/automations/{workflowId}/actions/start-all-emails`

### `MailchimpContracts1.Automations.Emails`

- `list(workflowId:)`: `GET /3.0/automations/{workflowId}/emails`
- `get(workflowId:workflowEmailId:)`: `GET /3.0/automations/{workflowId}/emails/{workflowEmailId}`
- `update(workflowId:workflowEmailId:_:)`: `PATCH /3.0/automations/{workflowId}/emails/{workflowEmailId}`
- `delete(workflowId:workflowEmailId:)`: `DELETE /3.0/automations/{workflowId}/emails/{workflowEmailId}`

### `MailchimpContracts1.Automations.Emails.Actions.Pause`

- `create(workflowId:workflowEmailId:)`: `POST /3.0/automations/{workflowId}/emails/{workflowEmailId}/actions/pause`

### `MailchimpContracts1.Automations.Emails.Actions.Start`

- `create(workflowId:workflowEmailId:)`: `POST /3.0/automations/{workflowId}/emails/{workflowEmailId}/actions/start`

### `MailchimpContracts1.Automations.Emails.Queue`

- `list(workflowId:workflowEmailId:)`: `GET /3.0/automations/{workflowId}/emails/{workflowEmailId}/queue`
- `create(workflowId:workflowEmailId:_:)`: `POST /3.0/automations/{workflowId}/emails/{workflowEmailId}/queue`
- `get(workflowId:workflowEmailId:subscriberHash:)`: `GET /3.0/automations/{workflowId}/emails/{workflowEmailId}/queue/{subscriberHash}`

### `MailchimpContracts1.Automations.RemovedSubscribers`

- `list(workflowId:)`: `GET /3.0/automations/{workflowId}/removed-subscribers`
- `create(workflowId:_:)`: `POST /3.0/automations/{workflowId}/removed-subscribers`
- `get(workflowId:subscriberHash:)`: `GET /3.0/automations/{workflowId}/removed-subscribers/{subscriberHash}`

### `MailchimpContracts1.BatchWebhooks`

- `list(_:)`: `GET /3.0/batch-webhooks`
- `create(_:)`: `POST /3.0/batch-webhooks`
- `get(batchWebhookId:_:)`: `GET /3.0/batch-webhooks/{batchWebhookId}`
- `update(batchWebhookId:_:)`: `PATCH /3.0/batch-webhooks/{batchWebhookId}`
- `delete(batchWebhookId:)`: `DELETE /3.0/batch-webhooks/{batchWebhookId}`

### `MailchimpContracts1.Batches`

- `list(_:)`: `GET /3.0/batches`
- `create(_:)`: `POST /3.0/batches`
- `get(batchId:_:)`: `GET /3.0/batches/{batchId}`
- `delete(batchId:)`: `DELETE /3.0/batches/{batchId}`

### `MailchimpContracts1.CampaignFolders`

- `get(_:)`: `GET /3.0/campaign-folders`
- `create(_:)`: `POST /3.0/campaign-folders`
- `get(folderId:_:)`: `GET /3.0/campaign-folders/{folderId}`
- `update(folderId:_:)`: `PATCH /3.0/campaign-folders/{folderId}`
- `delete(folderId:)`: `DELETE /3.0/campaign-folders/{folderId}`

### `MailchimpContracts1.Campaigns`

- `list(_:)`: `GET /3.0/campaigns`
- `create(_:)`: `POST /3.0/campaigns`
- `get(campaignId:_:)`: `GET /3.0/campaigns/{campaignId}`
- `update(campaignId:_:)`: `PATCH /3.0/campaigns/{campaignId}`
- `delete(campaignId:)`: `DELETE /3.0/campaigns/{campaignId}`

### `MailchimpContracts1.Campaigns.Actions.CancelSend`

- `create(campaignId:)`: `POST /3.0/campaigns/{campaignId}/actions/cancel-send`

### `MailchimpContracts1.Campaigns.Actions.CreateResend`

- `create(campaignId:_:)`: `POST /3.0/campaigns/{campaignId}/actions/create-resend`

### `MailchimpContracts1.Campaigns.Actions.Pause`

- `create(campaignId:)`: `POST /3.0/campaigns/{campaignId}/actions/pause`

### `MailchimpContracts1.Campaigns.Actions.Replicate`

- `create(campaignId:)`: `POST /3.0/campaigns/{campaignId}/actions/replicate`

### `MailchimpContracts1.Campaigns.Actions.Resume`

- `create(campaignId:)`: `POST /3.0/campaigns/{campaignId}/actions/resume`

### `MailchimpContracts1.Campaigns.Actions.Schedule`

- `create(campaignId:_:)`: `POST /3.0/campaigns/{campaignId}/actions/schedule`

### `MailchimpContracts1.Campaigns.Actions.Send`

- `create(campaignId:)`: `POST /3.0/campaigns/{campaignId}/actions/send`

### `MailchimpContracts1.Campaigns.Actions.Test`

- `create(campaignId:_:)`: `POST /3.0/campaigns/{campaignId}/actions/test`

### `MailchimpContracts1.Campaigns.Actions.Unschedule`

- `create(campaignId:)`: `POST /3.0/campaigns/{campaignId}/actions/unschedule`

### `MailchimpContracts1.Campaigns.Content`

- `get(campaignId:_:)`: `GET /3.0/campaigns/{campaignId}/content`
- `replace(campaignId:_:)`: `PUT /3.0/campaigns/{campaignId}/content`

### `MailchimpContracts1.Campaigns.Feedback`

- `list(campaignId:_:)`: `GET /3.0/campaigns/{campaignId}/feedback`
- `create(campaignId:_:)`: `POST /3.0/campaigns/{campaignId}/feedback`
- `get(campaignId:feedbackId:_:)`: `GET /3.0/campaigns/{campaignId}/feedback/{feedbackId}`
- `update(campaignId:feedbackId:_:)`: `PATCH /3.0/campaigns/{campaignId}/feedback/{feedbackId}`
- `delete(campaignId:feedbackId:)`: `DELETE /3.0/campaigns/{campaignId}/feedback/{feedbackId}`

### `MailchimpContracts1.Campaigns.SendChecklist`

- `get(campaignId:_:)`: `GET /3.0/campaigns/{campaignId}/send-checklist`

### `MailchimpContracts1.ConnectedSites`

- `list(_:)`: `GET /3.0/connected-sites`
- `create(_:)`: `POST /3.0/connected-sites`
- `get(connectedSiteId:_:)`: `GET /3.0/connected-sites/{connectedSiteId}`
- `update(connectedSiteId:_:)`: `PATCH /3.0/connected-sites/{connectedSiteId}`
- `delete(connectedSiteId:)`: `DELETE /3.0/connected-sites/{connectedSiteId}`

### `MailchimpContracts1.ConnectedSites.Actions.DisablePixel`

- `create(connectedSiteId:)`: `POST /3.0/connected-sites/{connectedSiteId}/actions/disable-pixel`

### `MailchimpContracts1.ConnectedSites.Actions.EnablePixel`

- `create(connectedSiteId:)`: `POST /3.0/connected-sites/{connectedSiteId}/actions/enable-pixel`

### `MailchimpContracts1.ConnectedSites.Actions.VerifyScriptInstallation`

- `create(connectedSiteId:)`: `POST /3.0/connected-sites/{connectedSiteId}/actions/verify-script-installation`

### `MailchimpContracts1.Conversations`

- `list(_:)`: `GET /3.0/conversations`
- `get(conversationId:_:)`: `GET /3.0/conversations/{conversationId}`

### `MailchimpContracts1.Conversations.Messages`

- `list(conversationId:_:)`: `GET /3.0/conversations/{conversationId}/messages`
- `get(conversationId:messageId:_:)`: `GET /3.0/conversations/{conversationId}/messages/{messageId}`

### `MailchimpContracts1.CustomerJourneys.Journeys.Steps.Actions.Trigger`

- `create(journeyId:stepId:_:)`: `POST /3.0/customer-journeys/journeys/{journeyId}/steps/{stepId}/actions/trigger`

### `MailchimpContracts1.Segments`

- `list(_:)`: `GET /3.0/segments`
- `create(_:)`: `POST /3.0/segments`
- `get(segmentId:_:)`: `GET /3.0/segments/{segmentId}`
- `update(segmentId:_:)`: `PATCH /3.0/segments/{segmentId}`
- `delete(segmentId:)`: `DELETE /3.0/segments/{segmentId}`

### `MailchimpContracts1.Segments.Count`

- `get(segmentId:)`: `GET /3.0/segments/{segmentId}/count`

### `MailchimpContracts1.Segments.Snapshots`

- `create(segmentId:)`: `POST /3.0/segments/{segmentId}/snapshots`
- `get(segmentId:snapshotId:)`: `GET /3.0/segments/{segmentId}/snapshots/{snapshotId}`

### `MailchimpContracts1.Segments.Snapshots.Members`

- `list(segmentId:snapshotId:_:)`: `GET /3.0/segments/{segmentId}/snapshots/{snapshotId}/members`

### `MailchimpContracts2.Ecommerce`

- `get()`: `GET /3.0/ecommerce`

### `MailchimpContracts2.Ecommerce.Orders`

- `list(_:)`: `GET /3.0/ecommerce/orders`

### `MailchimpContracts2.Ecommerce.Stores`

- `list(_:)`: `GET /3.0/ecommerce/stores`
- `create(_:)`: `POST /3.0/ecommerce/stores`
- `get(storeId:_:)`: `GET /3.0/ecommerce/stores/{storeId}`
- `update(storeId:_:)`: `PATCH /3.0/ecommerce/stores/{storeId}`
- `delete(storeId:)`: `DELETE /3.0/ecommerce/stores/{storeId}`

### `MailchimpContracts2.Ecommerce.Stores.Carts`

- `list(storeId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/carts`
- `create(storeId:_:)`: `POST /3.0/ecommerce/stores/{storeId}/carts`
- `get(storeId:cartId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/carts/{cartId}`
- `update(storeId:cartId:_:)`: `PATCH /3.0/ecommerce/stores/{storeId}/carts/{cartId}`
- `delete(storeId:cartId:)`: `DELETE /3.0/ecommerce/stores/{storeId}/carts/{cartId}`

### `MailchimpContracts2.Ecommerce.Stores.Carts.Lines`

- `list(storeId:cartId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/carts/{cartId}/lines`
- `create(storeId:cartId:_:)`: `POST /3.0/ecommerce/stores/{storeId}/carts/{cartId}/lines`
- `get(storeId:cartId:lineId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/carts/{cartId}/lines/{lineId}`
- `update(storeId:cartId:lineId:_:)`: `PATCH /3.0/ecommerce/stores/{storeId}/carts/{cartId}/lines/{lineId}`
- `delete(storeId:cartId:lineId:)`: `DELETE /3.0/ecommerce/stores/{storeId}/carts/{cartId}/lines/{lineId}`

### `MailchimpContracts2.Ecommerce.Stores.Customers`

- `list(storeId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/customers`
- `create(storeId:_:)`: `POST /3.0/ecommerce/stores/{storeId}/customers`
- `get(storeId:customerId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/customers/{customerId}`
- `upsert(storeId:customerId:_:)`: `PUT /3.0/ecommerce/stores/{storeId}/customers/{customerId}`
- `update(storeId:customerId:_:)`: `PATCH /3.0/ecommerce/stores/{storeId}/customers/{customerId}`
- `delete(storeId:customerId:)`: `DELETE /3.0/ecommerce/stores/{storeId}/customers/{customerId}`

### `MailchimpContracts2.Ecommerce.Stores.Orders`

- `list(storeId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/orders`
- `create(storeId:_:)`: `POST /3.0/ecommerce/stores/{storeId}/orders`
- `get(storeId:orderId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/orders/{orderId}`
- `update(storeId:orderId:_:)`: `PATCH /3.0/ecommerce/stores/{storeId}/orders/{orderId}`
- `delete(storeId:orderId:)`: `DELETE /3.0/ecommerce/stores/{storeId}/orders/{orderId}`

### `MailchimpContracts2.Ecommerce.Stores.Orders.Lines`

- `list(storeId:orderId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/orders/{orderId}/lines`
- `create(storeId:orderId:_:)`: `POST /3.0/ecommerce/stores/{storeId}/orders/{orderId}/lines`
- `get(storeId:orderId:lineId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/orders/{orderId}/lines/{lineId}`
- `update(storeId:orderId:lineId:_:)`: `PATCH /3.0/ecommerce/stores/{storeId}/orders/{orderId}/lines/{lineId}`
- `delete(storeId:orderId:lineId:)`: `DELETE /3.0/ecommerce/stores/{storeId}/orders/{orderId}/lines/{lineId}`

### `MailchimpContracts2.Ecommerce.Stores.Products`

- `list(storeId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/products`
- `create(storeId:_:)`: `POST /3.0/ecommerce/stores/{storeId}/products`
- `get(storeId:productId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/products/{productId}`
- `upsert(storeId:productId:_:)`: `PUT /3.0/ecommerce/stores/{storeId}/products/{productId}`
- `update(storeId:productId:_:)`: `PATCH /3.0/ecommerce/stores/{storeId}/products/{productId}`
- `delete(storeId:productId:)`: `DELETE /3.0/ecommerce/stores/{storeId}/products/{productId}`

### `MailchimpContracts2.Ecommerce.Stores.Products.Images`

- `list(storeId:productId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/products/{productId}/images`
- `create(storeId:productId:_:)`: `POST /3.0/ecommerce/stores/{storeId}/products/{productId}/images`
- `get(storeId:productId:imageId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/products/{productId}/images/{imageId}`
- `update(storeId:productId:imageId:_:)`: `PATCH /3.0/ecommerce/stores/{storeId}/products/{productId}/images/{imageId}`
- `delete(storeId:productId:imageId:)`: `DELETE /3.0/ecommerce/stores/{storeId}/products/{productId}/images/{imageId}`

### `MailchimpContracts2.Ecommerce.Stores.Products.Variants`

- `list(storeId:productId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/products/{productId}/variants`
- `create(storeId:productId:_:)`: `POST /3.0/ecommerce/stores/{storeId}/products/{productId}/variants`
- `get(storeId:productId:variantId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/products/{productId}/variants/{variantId}`
- `upsert(storeId:productId:variantId:_:)`: `PUT /3.0/ecommerce/stores/{storeId}/products/{productId}/variants/{variantId}`
- `update(storeId:productId:variantId:_:)`: `PATCH /3.0/ecommerce/stores/{storeId}/products/{productId}/variants/{variantId}`
- `delete(storeId:productId:variantId:)`: `DELETE /3.0/ecommerce/stores/{storeId}/products/{productId}/variants/{variantId}`

### `MailchimpContracts2.Ecommerce.Stores.PromoRules`

- `list(storeId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/promo-rules`
- `create(storeId:_:)`: `POST /3.0/ecommerce/stores/{storeId}/promo-rules`
- `get(storeId:promoRuleId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/promo-rules/{promoRuleId}`
- `update(storeId:promoRuleId:_:)`: `PATCH /3.0/ecommerce/stores/{storeId}/promo-rules/{promoRuleId}`
- `delete(storeId:promoRuleId:)`: `DELETE /3.0/ecommerce/stores/{storeId}/promo-rules/{promoRuleId}`

### `MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes`

- `list(storeId:promoRuleId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/promo-rules/{promoRuleId}/promo-codes`
- `create(storeId:promoRuleId:_:)`: `POST /3.0/ecommerce/stores/{storeId}/promo-rules/{promoRuleId}/promo-codes`
- `get(storeId:promoRuleId:promoCodeId:_:)`: `GET /3.0/ecommerce/stores/{storeId}/promo-rules/{promoRuleId}/promo-codes/{promoCodeId}`
- `update(storeId:promoRuleId:promoCodeId:_:)`: `PATCH /3.0/ecommerce/stores/{storeId}/promo-rules/{promoRuleId}/promo-codes/{promoCodeId}`
- `delete(storeId:promoRuleId:promoCodeId:)`: `DELETE /3.0/ecommerce/stores/{storeId}/promo-rules/{promoRuleId}/promo-codes/{promoCodeId}`

### `MailchimpContracts2.FacebookAds`

- `list(_:)`: `GET /3.0/facebook-ads`
- `get(outreachId:_:)`: `GET /3.0/facebook-ads/{outreachId}`

### `MailchimpContracts2.FileManager`

- `list()`: `GET /3.0/file-manager`

### `MailchimpContracts2.FileManager.Files`

- `list(_:)`: `GET /3.0/file-manager/files`
- `create(_:)`: `POST /3.0/file-manager/files`
- `get(fileId:_:)`: `GET /3.0/file-manager/files/{fileId}`
- `update(fileId:_:)`: `PATCH /3.0/file-manager/files/{fileId}`
- `delete(fileId:)`: `DELETE /3.0/file-manager/files/{fileId}`

### `MailchimpContracts2.FileManager.Folders`

- `list(_:)`: `GET /3.0/file-manager/folders`
- `create(_:)`: `POST /3.0/file-manager/folders`
- `get(folderId:_:)`: `GET /3.0/file-manager/folders/{folderId}`
- `update(folderId:_:)`: `PATCH /3.0/file-manager/folders/{folderId}`
- `delete(folderId:)`: `DELETE /3.0/file-manager/folders/{folderId}`

### `MailchimpContracts2.FileManager.Folders.Files`

- `list(folderId:_:)`: `GET /3.0/file-manager/folders/{folderId}/files`

### `MailchimpContracts2.LandingPages`

- `list(_:)`: `GET /3.0/landing-pages`
- `create(_:_:)`: `POST /3.0/landing-pages`
- `get(pageId:_:)`: `GET /3.0/landing-pages/{pageId}`
- `update(pageId:_:)`: `PATCH /3.0/landing-pages/{pageId}`
- `delete(pageId:)`: `DELETE /3.0/landing-pages/{pageId}`

### `MailchimpContracts2.LandingPages.Actions.Publish`

- `create(pageId:)`: `POST /3.0/landing-pages/{pageId}/actions/publish`

### `MailchimpContracts2.LandingPages.Actions.Unpublish`

- `create(pageId:)`: `POST /3.0/landing-pages/{pageId}/actions/unpublish`

### `MailchimpContracts2.LandingPages.Content`

- `get(pageId:_:)`: `GET /3.0/landing-pages/{pageId}/content`

### `MailchimpContracts3.Lists`

- `list(_:)`: `GET /3.0/lists`
- `create(_:)`: `POST /3.0/lists`
- `get(listId:_:)`: `GET /3.0/lists/{listId}`
- `batchMembers(listId:_:_:)`: `POST /3.0/lists/{listId}`
- `update(listId:_:)`: `PATCH /3.0/lists/{listId}`
- `delete(listId:)`: `DELETE /3.0/lists/{listId}`

### `MailchimpContracts3.Lists.AbuseReports`

- `list(listId:_:)`: `GET /3.0/lists/{listId}/abuse-reports`
- `get(listId:reportId:_:)`: `GET /3.0/lists/{listId}/abuse-reports/{reportId}`

### `MailchimpContracts3.Lists.Activity`

- `list(listId:_:)`: `GET /3.0/lists/{listId}/activity`

### `MailchimpContracts3.Lists.Clients`

- `list(listId:_:)`: `GET /3.0/lists/{listId}/clients`

### `MailchimpContracts3.Lists.GrowthHistory`

- `list(listId:_:)`: `GET /3.0/lists/{listId}/growth-history`
- `get(listId:month:_:)`: `GET /3.0/lists/{listId}/growth-history/{month}`

### `MailchimpContracts3.Lists.InterestCategories`

- `list(listId:_:)`: `GET /3.0/lists/{listId}/interest-categories`
- `create(listId:_:)`: `POST /3.0/lists/{listId}/interest-categories`
- `get(listId:interestCategoryId:_:)`: `GET /3.0/lists/{listId}/interest-categories/{interestCategoryId}`
- `update(listId:interestCategoryId:_:)`: `PATCH /3.0/lists/{listId}/interest-categories/{interestCategoryId}`
- `delete(listId:interestCategoryId:)`: `DELETE /3.0/lists/{listId}/interest-categories/{interestCategoryId}`

### `MailchimpContracts3.Lists.InterestCategories.Interests`

- `list(listId:interestCategoryId:_:)`: `GET /3.0/lists/{listId}/interest-categories/{interestCategoryId}/interests`
- `create(listId:interestCategoryId:_:)`: `POST /3.0/lists/{listId}/interest-categories/{interestCategoryId}/interests`
- `get(listId:interestCategoryId:interestId:_:)`: `GET /3.0/lists/{listId}/interest-categories/{interestCategoryId}/interests/{interestId}`
- `update(listId:interestCategoryId:interestId:_:)`: `PATCH /3.0/lists/{listId}/interest-categories/{interestCategoryId}/interests/{interestId}`
- `delete(listId:interestCategoryId:interestId:)`: `DELETE /3.0/lists/{listId}/interest-categories/{interestCategoryId}/interests/{interestId}`

### `MailchimpContracts3.Lists.Locations`

- `list(listId:_:)`: `GET /3.0/lists/{listId}/locations`

### `MailchimpContracts3.Lists.Members`

- `list(listId:_:)`: `GET /3.0/lists/{listId}/members`
- `create(listId:_:_:)`: `POST /3.0/lists/{listId}/members`
- `get(listId:subscriberHash:_:)`: `GET /3.0/lists/{listId}/members/{subscriberHash}`
- `upsert(listId:subscriberHash:_:_:)`: `PUT /3.0/lists/{listId}/members/{subscriberHash}`
- `update(listId:subscriberHash:_:_:)`: `PATCH /3.0/lists/{listId}/members/{subscriberHash}`
- `delete(listId:subscriberHash:)`: `DELETE /3.0/lists/{listId}/members/{subscriberHash}`

### `MailchimpContracts3.Lists.Members.Actions.DeletePermanent`

- `create(listId:subscriberHash:)`: `POST /3.0/lists/{listId}/members/{subscriberHash}/actions/delete-permanent`

### `MailchimpContracts3.Lists.Members.Activity`

- `list(listId:subscriberHash:_:)`: `GET /3.0/lists/{listId}/members/{subscriberHash}/activity`

### `MailchimpContracts3.Lists.Members.ActivityFeed`

- `list(listId:subscriberHash:_:)`: `GET /3.0/lists/{listId}/members/{subscriberHash}/activity-feed`

### `MailchimpContracts3.Lists.Members.Events`

- `list(listId:subscriberHash:_:)`: `GET /3.0/lists/{listId}/members/{subscriberHash}/events`
- `create(listId:subscriberHash:_:)`: `POST /3.0/lists/{listId}/members/{subscriberHash}/events`

### `MailchimpContracts3.Lists.Members.Goals`

- `list(listId:subscriberHash:_:)`: `GET /3.0/lists/{listId}/members/{subscriberHash}/goals`

### `MailchimpContracts3.Lists.Members.Notes`

- `list(listId:subscriberHash:_:)`: `GET /3.0/lists/{listId}/members/{subscriberHash}/notes`
- `create(listId:subscriberHash:_:)`: `POST /3.0/lists/{listId}/members/{subscriberHash}/notes`
- `get(listId:subscriberHash:noteId:_:)`: `GET /3.0/lists/{listId}/members/{subscriberHash}/notes/{noteId}`
- `update(listId:subscriberHash:noteId:_:)`: `PATCH /3.0/lists/{listId}/members/{subscriberHash}/notes/{noteId}`
- `delete(listId:subscriberHash:noteId:)`: `DELETE /3.0/lists/{listId}/members/{subscriberHash}/notes/{noteId}`

### `MailchimpContracts3.Lists.Members.Tags`

- `list(listId:subscriberHash:_:)`: `GET /3.0/lists/{listId}/members/{subscriberHash}/tags`
- `create(listId:subscriberHash:_:)`: `POST /3.0/lists/{listId}/members/{subscriberHash}/tags`

### `MailchimpContracts3.Lists.MergeFields`

- `list(listId:_:)`: `GET /3.0/lists/{listId}/merge-fields`
- `create(listId:_:)`: `POST /3.0/lists/{listId}/merge-fields`
- `get(listId:mergeId:_:)`: `GET /3.0/lists/{listId}/merge-fields/{mergeId}`
- `update(listId:mergeId:_:)`: `PATCH /3.0/lists/{listId}/merge-fields/{mergeId}`
- `delete(listId:mergeId:)`: `DELETE /3.0/lists/{listId}/merge-fields/{mergeId}`

### `MailchimpContracts3.Lists.Segments`

- `list(listId:_:)`: `GET /3.0/lists/{listId}/segments`
- `create(listId:_:)`: `POST /3.0/lists/{listId}/segments`
- `get(listId:segmentId:_:)`: `GET /3.0/lists/{listId}/segments/{segmentId}`
- `batchMembers(listId:segmentId:_:)`: `POST /3.0/lists/{listId}/segments/{segmentId}`
- `update(listId:segmentId:_:)`: `PATCH /3.0/lists/{listId}/segments/{segmentId}`
- `delete(listId:segmentId:)`: `DELETE /3.0/lists/{listId}/segments/{segmentId}`

### `MailchimpContracts3.Lists.Segments.Members`

- `list(listId:segmentId:_:)`: `GET /3.0/lists/{listId}/segments/{segmentId}/members`
- `create(listId:segmentId:_:)`: `POST /3.0/lists/{listId}/segments/{segmentId}/members`
- `delete(listId:segmentId:subscriberHash:)`: `DELETE /3.0/lists/{listId}/segments/{segmentId}/members/{subscriberHash}`

### `MailchimpContracts3.Lists.SignupForms`

- `list(listId:)`: `GET /3.0/lists/{listId}/signup-forms`
- `create(listId:_:)`: `POST /3.0/lists/{listId}/signup-forms`

### `MailchimpContracts3.Lists.Surveys`

- `get(listId:)`: `GET /3.0/lists/{listId}/surveys`
- `create(listId:_:)`: `POST /3.0/lists/{listId}/surveys`
- `get(listId:surveyId:)`: `GET /3.0/lists/{listId}/surveys/{surveyId}`
- `update(listId:surveyId:_:)`: `PATCH /3.0/lists/{listId}/surveys/{surveyId}`
- `delete(listId:surveyId:)`: `DELETE /3.0/lists/{listId}/surveys/{surveyId}`

### `MailchimpContracts3.Lists.Surveys.Actions.CreateEmail`

- `create(listId:surveyId:)`: `POST /3.0/lists/{listId}/surveys/{surveyId}/actions/create-email`

### `MailchimpContracts3.Lists.Surveys.Actions.Publish`

- `create(listId:surveyId:)`: `POST /3.0/lists/{listId}/surveys/{surveyId}/actions/publish`

### `MailchimpContracts3.Lists.Surveys.Actions.Replicate`

- `create(listId:surveyId:_:)`: `POST /3.0/lists/{listId}/surveys/{surveyId}/actions/replicate`

### `MailchimpContracts3.Lists.Surveys.Actions.Unpublish`

- `create(listId:surveyId:)`: `POST /3.0/lists/{listId}/surveys/{surveyId}/actions/unpublish`

### `MailchimpContracts3.Lists.TagSearch`

- `list(listId:_:)`: `GET /3.0/lists/{listId}/tag-search`

### `MailchimpContracts3.Lists.Webhooks`

- `list(listId:)`: `GET /3.0/lists/{listId}/webhooks`
- `create(listId:_:)`: `POST /3.0/lists/{listId}/webhooks`
- `get(listId:webhookId:)`: `GET /3.0/lists/{listId}/webhooks/{webhookId}`
- `update(listId:webhookId:_:)`: `PATCH /3.0/lists/{listId}/webhooks/{webhookId}`
- `delete(listId:webhookId:)`: `DELETE /3.0/lists/{listId}/webhooks/{webhookId}`

### `MailchimpContracts3.Ping`

- `get()`: `GET /3.0/ping`

### `MailchimpContracts3.Reporting`

- `list()`: `GET /3.0/reporting`

### `MailchimpContracts3.Reporting.FacebookAds`

- `list(_:)`: `GET /3.0/reporting/facebook-ads`
- `get(outreachId:_:)`: `GET /3.0/reporting/facebook-ads/{outreachId}`

### `MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity`

- `list(outreachId:_:)`: `GET /3.0/reporting/facebook-ads/{outreachId}/ecommerce-product-activity`

### `MailchimpContracts3.Reporting.LandingPages`

- `list(_:)`: `GET /3.0/reporting/landing-pages`
- `get(outreachId:_:)`: `GET /3.0/reporting/landing-pages/{outreachId}`

### `MailchimpContracts3.Reporting.Surveys`

- `list(_:)`: `GET /3.0/reporting/surveys`
- `get(surveyId:_:)`: `GET /3.0/reporting/surveys/{surveyId}`

### `MailchimpContracts3.Reporting.Surveys.Questions`

- `list(surveyId:_:)`: `GET /3.0/reporting/surveys/{surveyId}/questions`
- `get(surveyId:questionId:_:)`: `GET /3.0/reporting/surveys/{surveyId}/questions/{questionId}`

### `MailchimpContracts3.Reporting.Surveys.Questions.Answers`

- `list(surveyId:questionId:_:)`: `GET /3.0/reporting/surveys/{surveyId}/questions/{questionId}/answers`

### `MailchimpContracts3.Reporting.Surveys.Responses`

- `list(surveyId:_:)`: `GET /3.0/reporting/surveys/{surveyId}/responses`
- `get(surveyId:responseId:)`: `GET /3.0/reporting/surveys/{surveyId}/responses/{responseId}`

### `MailchimpContracts4.Reports`

- `list(_:)`: `GET /3.0/reports`
- `get(campaignId:_:)`: `GET /3.0/reports/{campaignId}`

### `MailchimpContracts4.Reports.AbuseReports`

- `list(campaignId:_:)`: `GET /3.0/reports/{campaignId}/abuse-reports`
- `get(campaignId:reportId:_:)`: `GET /3.0/reports/{campaignId}/abuse-reports/{reportId}`

### `MailchimpContracts4.Reports.Advice`

- `list(campaignId:_:)`: `GET /3.0/reports/{campaignId}/advice`

### `MailchimpContracts4.Reports.ClickDetails`

- `list(campaignId:_:)`: `GET /3.0/reports/{campaignId}/click-details`
- `get(campaignId:linkId:_:)`: `GET /3.0/reports/{campaignId}/click-details/{linkId}`

### `MailchimpContracts4.Reports.ClickDetails.Members`

- `list(campaignId:linkId:_:)`: `GET /3.0/reports/{campaignId}/click-details/{linkId}/members`
- `get(campaignId:linkId:subscriberHash:_:)`: `GET /3.0/reports/{campaignId}/click-details/{linkId}/members/{subscriberHash}`

### `MailchimpContracts4.Reports.DomainPerformance`

- `list(campaignId:_:)`: `GET /3.0/reports/{campaignId}/domain-performance`

### `MailchimpContracts4.Reports.EcommerceProductActivity`

- `list(campaignId:_:)`: `GET /3.0/reports/{campaignId}/ecommerce-product-activity`

### `MailchimpContracts4.Reports.Eepurl`

- `list(campaignId:_:)`: `GET /3.0/reports/{campaignId}/eepurl`

### `MailchimpContracts4.Reports.EmailActivity`

- `list(campaignId:_:)`: `GET /3.0/reports/{campaignId}/email-activity`
- `get(campaignId:subscriberHash:_:)`: `GET /3.0/reports/{campaignId}/email-activity/{subscriberHash}`

### `MailchimpContracts4.Reports.Locations`

- `list(campaignId:_:)`: `GET /3.0/reports/{campaignId}/locations`

### `MailchimpContracts4.Reports.OpenDetails`

- `list(campaignId:_:)`: `GET /3.0/reports/{campaignId}/open-details`
- `get(campaignId:subscriberHash:_:)`: `GET /3.0/reports/{campaignId}/open-details/{subscriberHash}`

### `MailchimpContracts4.Reports.SentTo`

- `list(campaignId:_:)`: `GET /3.0/reports/{campaignId}/sent-to`
- `get(campaignId:subscriberHash:_:)`: `GET /3.0/reports/{campaignId}/sent-to/{subscriberHash}`

### `MailchimpContracts4.Reports.SubReports`

- `list(campaignId:_:)`: `GET /3.0/reports/{campaignId}/sub-reports`

### `MailchimpContracts4.Reports.Unsubscribed`

- `list(campaignId:_:)`: `GET /3.0/reports/{campaignId}/unsubscribed`
- `get(campaignId:subscriberHash:_:)`: `GET /3.0/reports/{campaignId}/unsubscribed/{subscriberHash}`

### `MailchimpContracts4.SearchCampaigns`

- `list(_:)`: `GET /3.0/search-campaigns`

### `MailchimpContracts4.SearchMembers`

- `get(_:)`: `GET /3.0/search-members`

### `MailchimpContracts4.SmsCampaigns`

- `list(_:)`: `GET /3.0/sms-campaigns`
- `create(_:)`: `POST /3.0/sms-campaigns`
- `get(smsCampaignId:_:)`: `GET /3.0/sms-campaigns/{smsCampaignId}`
- `update(smsCampaignId:_:)`: `PATCH /3.0/sms-campaigns/{smsCampaignId}`
- `delete(smsCampaignId:)`: `DELETE /3.0/sms-campaigns/{smsCampaignId}`

### `MailchimpContracts4.SmsCampaigns.Actions.CancelSend`

- `create(smsCampaignId:)`: `POST /3.0/sms-campaigns/{smsCampaignId}/actions/cancel-send`

### `MailchimpContracts4.SmsCampaigns.Actions.Schedule`

- `create(smsCampaignId:_:)`: `POST /3.0/sms-campaigns/{smsCampaignId}/actions/schedule`

### `MailchimpContracts4.SmsCampaigns.Actions.Send`

- `create(smsCampaignId:)`: `POST /3.0/sms-campaigns/{smsCampaignId}/actions/send`

### `MailchimpContracts4.SmsCampaigns.Content`

- `get(smsCampaignId:_:)`: `GET /3.0/sms-campaigns/{smsCampaignId}/content`
- `replace(smsCampaignId:_:)`: `PUT /3.0/sms-campaigns/{smsCampaignId}/content`

### `MailchimpContracts4.TemplateFolders`

- `list(_:)`: `GET /3.0/template-folders`
- `create(_:)`: `POST /3.0/template-folders`
- `get(folderId:_:)`: `GET /3.0/template-folders/{folderId}`
- `update(folderId:_:)`: `PATCH /3.0/template-folders/{folderId}`
- `delete(folderId:)`: `DELETE /3.0/template-folders/{folderId}`

### `MailchimpContracts4.Templates`

- `list(_:)`: `GET /3.0/templates`
- `create(_:)`: `POST /3.0/templates`
- `get(templateId:_:)`: `GET /3.0/templates/{templateId}`
- `update(templateId:_:)`: `PATCH /3.0/templates/{templateId}`
- `delete(templateId:)`: `DELETE /3.0/templates/{templateId}`

### `MailchimpContracts4.Templates.DefaultContent`

- `get(templateId:_:)`: `GET /3.0/templates/{templateId}/default-content`

### `MailchimpContracts4.VerifiedDomains`

- `list()`: `GET /3.0/verified-domains`
- `create(_:)`: `POST /3.0/verified-domains`
- `get(domainName:)`: `GET /3.0/verified-domains/{domainName}`
- `delete(domainName:)`: `DELETE /3.0/verified-domains/{domainName}`

### `MailchimpContracts4.VerifiedDomains.Actions.Verify`

- `create(domainName:_:)`: `POST /3.0/verified-domains/{domainName}/actions/verify`

## Laws

- `Mailchimp.API.Laws.reads(_:)`

## Left out

- Signing in with OAuth: the description has no operation for it. The package takes an API key, or a token you already have together with its origin.
- The Mailchimp Transactional API, which is another API.

## Notice

`Tests/Fixtures/openapi.json` is Mailchimp's own description, Copyright © 2026 Intuit Inc., under the Apache License 2.0. It keeps that licence, and its `LICENSE` and `NOTICE` stand beside it. Our AGPL and commercial licence cover only what we add. This package is independent of Mailchimp.
