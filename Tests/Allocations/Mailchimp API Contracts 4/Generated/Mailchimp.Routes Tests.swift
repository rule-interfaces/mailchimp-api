#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mailchimp_API_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MailchimpContracts4.Reports.AbuseReports.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.AbuseReports.List.route) }
            Self.record("MailchimpContracts4.Reports.AbuseReports.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.AbuseReports.Get.route) }
            Self.record("MailchimpContracts4.Reports.Advice.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.Advice.List.route) }
            Self.record("MailchimpContracts4.Reports.ClickDetails.Members.List.route", expected: 4) { Benchmark.consume(MailchimpContracts4.Reports.ClickDetails.Members.List.route) }
            Self.record("MailchimpContracts4.Reports.ClickDetails.Members.Get.route", expected: 4) { Benchmark.consume(MailchimpContracts4.Reports.ClickDetails.Members.Get.route) }
            Self.record("MailchimpContracts4.Reports.ClickDetails.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.ClickDetails.List.route) }
            Self.record("MailchimpContracts4.Reports.ClickDetails.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.ClickDetails.Get.route) }
            Self.record("MailchimpContracts4.Reports.DomainPerformance.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.DomainPerformance.List.route) }
            Self.record("MailchimpContracts4.Reports.EcommerceProductActivity.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.EcommerceProductActivity.List.route) }
            Self.record("MailchimpContracts4.Reports.Eepurl.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.Eepurl.List.route) }
            Self.record("MailchimpContracts4.Reports.EmailActivity.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.EmailActivity.List.route) }
            Self.record("MailchimpContracts4.Reports.EmailActivity.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.EmailActivity.Get.route) }
            Self.record("MailchimpContracts4.Reports.Locations.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.Locations.List.route) }
            Self.record("MailchimpContracts4.Reports.OpenDetails.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.OpenDetails.List.route) }
            Self.record("MailchimpContracts4.Reports.OpenDetails.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.OpenDetails.Get.route) }
            Self.record("MailchimpContracts4.Reports.SentTo.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.SentTo.List.route) }
            Self.record("MailchimpContracts4.Reports.SentTo.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.SentTo.Get.route) }
            Self.record("MailchimpContracts4.Reports.SubReports.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.SubReports.List.route) }
            Self.record("MailchimpContracts4.Reports.Unsubscribed.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.Unsubscribed.List.route) }
            Self.record("MailchimpContracts4.Reports.Unsubscribed.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Reports.Unsubscribed.Get.route) }
            Self.record("MailchimpContracts4.Reports.List.route", expected: 2) { Benchmark.consume(MailchimpContracts4.Reports.List.route) }
            Self.record("MailchimpContracts4.Reports.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts4.Reports.Get.route) }
            Self.record("MailchimpContracts4.SearchCampaigns.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.SearchCampaigns.List.route) }
            Self.record("MailchimpContracts4.SmsCampaigns.Actions.CancelSend.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts4.SmsCampaigns.Actions.CancelSend.Create.route) }
            Self.record("MailchimpContracts4.SmsCampaigns.Actions.Schedule.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts4.SmsCampaigns.Actions.Schedule.Create.route) }
            Self.record("MailchimpContracts4.SmsCampaigns.Actions.Send.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts4.SmsCampaigns.Actions.Send.Create.route) }
            Self.record("MailchimpContracts4.SmsCampaigns.Content.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts4.SmsCampaigns.Content.Get.route) }
            Self.record("MailchimpContracts4.SmsCampaigns.Content.Replace.route", expected: 3) { Benchmark.consume(MailchimpContracts4.SmsCampaigns.Content.Replace.route) }
            Self.record("MailchimpContracts4.SmsCampaigns.List.route", expected: 2) { Benchmark.consume(MailchimpContracts4.SmsCampaigns.List.route) }
            Self.record("MailchimpContracts4.SmsCampaigns.Create.route", expected: 2) { Benchmark.consume(MailchimpContracts4.SmsCampaigns.Create.route) }
            Self.record("MailchimpContracts4.SmsCampaigns.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts4.SmsCampaigns.Get.route) }
            Self.record("MailchimpContracts4.SmsCampaigns.Update.route", expected: 2) { Benchmark.consume(MailchimpContracts4.SmsCampaigns.Update.route) }
            Self.record("MailchimpContracts4.SmsCampaigns.Delete.route", expected: 2) { Benchmark.consume(MailchimpContracts4.SmsCampaigns.Delete.route) }
            Self.record("MailchimpContracts4.SearchMembers.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts4.SearchMembers.Get.route) }
            Self.record("MailchimpContracts4.TemplateFolders.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.TemplateFolders.List.route) }
            Self.record("MailchimpContracts4.TemplateFolders.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts4.TemplateFolders.Create.route) }
            Self.record("MailchimpContracts4.TemplateFolders.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts4.TemplateFolders.Get.route) }
            Self.record("MailchimpContracts4.TemplateFolders.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts4.TemplateFolders.Update.route) }
            Self.record("MailchimpContracts4.TemplateFolders.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts4.TemplateFolders.Delete.route) }
            Self.record("MailchimpContracts4.Templates.DefaultContent.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts4.Templates.DefaultContent.Get.route) }
            Self.record("MailchimpContracts4.Templates.List.route", expected: 2) { Benchmark.consume(MailchimpContracts4.Templates.List.route) }
            Self.record("MailchimpContracts4.Templates.Create.route", expected: 2) { Benchmark.consume(MailchimpContracts4.Templates.Create.route) }
            Self.record("MailchimpContracts4.Templates.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts4.Templates.Get.route) }
            Self.record("MailchimpContracts4.Templates.Update.route", expected: 2) { Benchmark.consume(MailchimpContracts4.Templates.Update.route) }
            Self.record("MailchimpContracts4.Templates.Delete.route", expected: 2) { Benchmark.consume(MailchimpContracts4.Templates.Delete.route) }
            Self.record("MailchimpContracts4.VerifiedDomains.Actions.Verify.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts4.VerifiedDomains.Actions.Verify.Create.route) }
            Self.record("MailchimpContracts4.VerifiedDomains.List.route", expected: 3) { Benchmark.consume(MailchimpContracts4.VerifiedDomains.List.route) }
            Self.record("MailchimpContracts4.VerifiedDomains.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts4.VerifiedDomains.Create.route) }
            Self.record("MailchimpContracts4.VerifiedDomains.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts4.VerifiedDomains.Get.route) }
            Self.record("MailchimpContracts4.VerifiedDomains.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts4.VerifiedDomains.Delete.route) }
        }
    }
#endif
