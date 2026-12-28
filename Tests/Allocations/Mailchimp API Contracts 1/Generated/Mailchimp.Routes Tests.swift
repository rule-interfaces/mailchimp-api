#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mailchimp_API_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MailchimpContracts1.AccountExports.List.route", expected: 2) { Benchmark.consume(MailchimpContracts1.AccountExports.List.route) }
            Self.record("MailchimpContracts1.AccountExports.Create.route", expected: 2) { Benchmark.consume(MailchimpContracts1.AccountExports.Create.route) }
            Self.record("MailchimpContracts1.AccountExports.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts1.AccountExports.Get.route) }
            Self.record("MailchimpContracts1.ActivityFeed.ChimpChatter.List.route", expected: 2) { Benchmark.consume(MailchimpContracts1.ActivityFeed.ChimpChatter.List.route) }
            Self.record("MailchimpContracts1.ActivityFeed.List.route", expected: 2) { Benchmark.consume(MailchimpContracts1.ActivityFeed.List.route) }
            Self.record("MailchimpContracts1.Audiences.Contacts.Actions.Archive.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts1.Audiences.Contacts.Actions.Archive.Create.route) }
            Self.record("MailchimpContracts1.Audiences.Contacts.Actions.Forget.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts1.Audiences.Contacts.Actions.Forget.Create.route) }
            Self.record("MailchimpContracts1.Audiences.Contacts.List.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Audiences.Contacts.List.route) }
            Self.record("MailchimpContracts1.Audiences.Contacts.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Audiences.Contacts.Create.route) }
            Self.record("MailchimpContracts1.Audiences.Contacts.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Audiences.Contacts.Get.route) }
            Self.record("MailchimpContracts1.Audiences.Contacts.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Audiences.Contacts.Update.route) }
            Self.record("MailchimpContracts1.Audiences.Contacts.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Audiences.Contacts.Delete.route) }
            Self.record("MailchimpContracts1.Segments.Snapshots.Members.List.route", expected: 4) { Benchmark.consume(MailchimpContracts1.Segments.Snapshots.Members.List.route) }
            Self.record("MailchimpContracts1.Segments.Snapshots.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Segments.Snapshots.Create.route) }
            Self.record("MailchimpContracts1.Segments.Snapshots.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Segments.Snapshots.Get.route) }
            Self.record("MailchimpContracts1.Segments.Count.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Segments.Count.Get.route) }
            Self.record("MailchimpContracts1.Segments.List.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Segments.List.route) }
            Self.record("MailchimpContracts1.Segments.Create.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Segments.Create.route) }
            Self.record("MailchimpContracts1.Segments.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Segments.Get.route) }
            Self.record("MailchimpContracts1.Segments.Update.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Segments.Update.route) }
            Self.record("MailchimpContracts1.Segments.Delete.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Segments.Delete.route) }
            Self.record("MailchimpContracts1.AuthorizedApps.List.route", expected: 2) { Benchmark.consume(MailchimpContracts1.AuthorizedApps.List.route) }
            Self.record("MailchimpContracts1.AuthorizedApps.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts1.AuthorizedApps.Get.route) }
            Self.record("MailchimpContracts1.Automations.Actions.Archive.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Automations.Actions.Archive.Create.route) }
            Self.record("MailchimpContracts1.Automations.Actions.PauseAllEmails.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts1.Automations.Actions.PauseAllEmails.Create.route) }
            Self.record("MailchimpContracts1.Automations.Actions.StartAllEmails.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts1.Automations.Actions.StartAllEmails.Create.route) }
            Self.record("MailchimpContracts1.Automations.Emails.Actions.Pause.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts1.Automations.Emails.Actions.Pause.Create.route) }
            Self.record("MailchimpContracts1.Automations.Emails.Actions.Start.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts1.Automations.Emails.Actions.Start.Create.route) }
            Self.record("MailchimpContracts1.Automations.Emails.Queue.List.route", expected: 4) { Benchmark.consume(MailchimpContracts1.Automations.Emails.Queue.List.route) }
            Self.record("MailchimpContracts1.Automations.Emails.Queue.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts1.Automations.Emails.Queue.Create.route) }
            Self.record("MailchimpContracts1.Automations.Emails.Queue.Get.route", expected: 4) { Benchmark.consume(MailchimpContracts1.Automations.Emails.Queue.Get.route) }
            Self.record("MailchimpContracts1.Automations.Emails.List.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Automations.Emails.List.route) }
            Self.record("MailchimpContracts1.Automations.Emails.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Automations.Emails.Get.route) }
            Self.record("MailchimpContracts1.Automations.Emails.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Automations.Emails.Update.route) }
            Self.record("MailchimpContracts1.Automations.Emails.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Automations.Emails.Delete.route) }
            Self.record("MailchimpContracts1.Automations.RemovedSubscribers.List.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Automations.RemovedSubscribers.List.route) }
            Self.record("MailchimpContracts1.Automations.RemovedSubscribers.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Automations.RemovedSubscribers.Create.route) }
            Self.record("MailchimpContracts1.Automations.RemovedSubscribers.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Automations.RemovedSubscribers.Get.route) }
            Self.record("MailchimpContracts1.Automations.List.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Automations.List.route) }
            Self.record("MailchimpContracts1.Automations.Create.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Automations.Create.route) }
            Self.record("MailchimpContracts1.Automations.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Automations.Get.route) }
            Self.record("MailchimpContracts1.BatchWebhooks.List.route", expected: 2) { Benchmark.consume(MailchimpContracts1.BatchWebhooks.List.route) }
            Self.record("MailchimpContracts1.BatchWebhooks.Create.route", expected: 2) { Benchmark.consume(MailchimpContracts1.BatchWebhooks.Create.route) }
            Self.record("MailchimpContracts1.BatchWebhooks.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts1.BatchWebhooks.Get.route) }
            Self.record("MailchimpContracts1.BatchWebhooks.Update.route", expected: 2) { Benchmark.consume(MailchimpContracts1.BatchWebhooks.Update.route) }
            Self.record("MailchimpContracts1.BatchWebhooks.Delete.route", expected: 2) { Benchmark.consume(MailchimpContracts1.BatchWebhooks.Delete.route) }
            Self.record("MailchimpContracts1.Batches.List.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Batches.List.route) }
            Self.record("MailchimpContracts1.Batches.Create.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Batches.Create.route) }
            Self.record("MailchimpContracts1.Batches.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Batches.Get.route) }
            Self.record("MailchimpContracts1.Batches.Delete.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Batches.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MailchimpContracts1.CampaignFolders.GetQuery.route", expected: 3) { Benchmark.consume(MailchimpContracts1.CampaignFolders.GetQuery.route) }
            Self.record("MailchimpContracts1.CampaignFolders.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.CampaignFolders.Create.route) }
            Self.record("MailchimpContracts1.CampaignFolders.GetFolderId.route", expected: 3) { Benchmark.consume(MailchimpContracts1.CampaignFolders.GetFolderId.route) }
            Self.record("MailchimpContracts1.CampaignFolders.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts1.CampaignFolders.Update.route) }
            Self.record("MailchimpContracts1.CampaignFolders.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts1.CampaignFolders.Delete.route) }
            Self.record("MailchimpContracts1.Campaigns.Actions.CancelSend.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Actions.CancelSend.Create.route) }
            Self.record("MailchimpContracts1.Campaigns.Actions.CreateResend.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Actions.CreateResend.Create.route) }
            Self.record("MailchimpContracts1.Campaigns.Actions.Pause.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Actions.Pause.Create.route) }
            Self.record("MailchimpContracts1.Campaigns.Actions.Replicate.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Actions.Replicate.Create.route) }
            Self.record("MailchimpContracts1.Campaigns.Actions.Resume.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Actions.Resume.Create.route) }
            Self.record("MailchimpContracts1.Campaigns.Actions.Schedule.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Actions.Schedule.Create.route) }
            Self.record("MailchimpContracts1.Campaigns.Actions.Send.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Actions.Send.Create.route) }
            Self.record("MailchimpContracts1.Campaigns.Actions.Test.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Actions.Test.Create.route) }
            Self.record("MailchimpContracts1.Campaigns.Actions.Unschedule.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Actions.Unschedule.Create.route) }
            Self.record("MailchimpContracts1.Campaigns.Content.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Content.Get.route) }
            Self.record("MailchimpContracts1.Campaigns.Content.Replace.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Content.Replace.route) }
            Self.record("MailchimpContracts1.Campaigns.Feedback.List.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Feedback.List.route) }
            Self.record("MailchimpContracts1.Campaigns.Feedback.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Feedback.Create.route) }
            Self.record("MailchimpContracts1.Campaigns.Feedback.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Feedback.Get.route) }
            Self.record("MailchimpContracts1.Campaigns.Feedback.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Feedback.Update.route) }
            Self.record("MailchimpContracts1.Campaigns.Feedback.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.Feedback.Delete.route) }
            Self.record("MailchimpContracts1.Campaigns.SendChecklist.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Campaigns.SendChecklist.Get.route) }
            Self.record("MailchimpContracts1.Campaigns.List.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Campaigns.List.route) }
            Self.record("MailchimpContracts1.Campaigns.Create.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Campaigns.Create.route) }
            Self.record("MailchimpContracts1.Campaigns.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Campaigns.Get.route) }
            Self.record("MailchimpContracts1.Campaigns.Update.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Campaigns.Update.route) }
            Self.record("MailchimpContracts1.Campaigns.Delete.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Campaigns.Delete.route) }
            Self.record("MailchimpContracts1.ConnectedSites.Actions.VerifyScriptInstallation.Create.route", expected: 4) {
                Benchmark.consume(MailchimpContracts1.ConnectedSites.Actions.VerifyScriptInstallation.Create.route)
            }
            Self.record("MailchimpContracts1.ConnectedSites.Actions.EnablePixel.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts1.ConnectedSites.Actions.EnablePixel.Create.route) }
            Self.record("MailchimpContracts1.ConnectedSites.Actions.DisablePixel.Create.route", expected: 3) {
                Benchmark.consume(MailchimpContracts1.ConnectedSites.Actions.DisablePixel.Create.route)
            }
            Self.record("MailchimpContracts1.ConnectedSites.List.route", expected: 2) { Benchmark.consume(MailchimpContracts1.ConnectedSites.List.route) }
            Self.record("MailchimpContracts1.ConnectedSites.Create.route", expected: 2) { Benchmark.consume(MailchimpContracts1.ConnectedSites.Create.route) }
            Self.record("MailchimpContracts1.ConnectedSites.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts1.ConnectedSites.Get.route) }
            Self.record("MailchimpContracts1.ConnectedSites.Update.route", expected: 2) { Benchmark.consume(MailchimpContracts1.ConnectedSites.Update.route) }
            Self.record("MailchimpContracts1.ConnectedSites.Delete.route", expected: 2) { Benchmark.consume(MailchimpContracts1.ConnectedSites.Delete.route) }
            Self.record("MailchimpContracts1.Conversations.Messages.List.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Conversations.Messages.List.route) }
            Self.record("MailchimpContracts1.Conversations.Messages.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts1.Conversations.Messages.Get.route) }
            Self.record("MailchimpContracts1.Conversations.List.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Conversations.List.route) }
            Self.record("MailchimpContracts1.Conversations.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts1.Conversations.Get.route) }
            Self.record("MailchimpContracts1.CustomerJourneys.Journeys.Steps.Actions.Trigger.Create.route", expected: 5) {
                Benchmark.consume(MailchimpContracts1.CustomerJourneys.Journeys.Steps.Actions.Trigger.Create.route)
            }
        }
    }
#endif
