#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mailchimp_API_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MailchimpContracts3.Lists.AbuseReports.List.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.AbuseReports.List.route) }
            Self.record("MailchimpContracts3.Lists.AbuseReports.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.AbuseReports.Get.route) }
            Self.record("MailchimpContracts3.Lists.Activity.List.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Activity.List.route) }
            Self.record("MailchimpContracts3.Lists.Clients.List.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Clients.List.route) }
            Self.record("MailchimpContracts3.Lists.GrowthHistory.List.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.GrowthHistory.List.route) }
            Self.record("MailchimpContracts3.Lists.GrowthHistory.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.GrowthHistory.Get.route) }
            Self.record("MailchimpContracts3.Lists.InterestCategories.Interests.List.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.InterestCategories.Interests.List.route) }
            Self.record("MailchimpContracts3.Lists.InterestCategories.Interests.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.InterestCategories.Interests.Create.route) }
            Self.record("MailchimpContracts3.Lists.InterestCategories.Interests.Get.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.InterestCategories.Interests.Get.route) }
            Self.record("MailchimpContracts3.Lists.InterestCategories.Interests.Update.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.InterestCategories.Interests.Update.route) }
            Self.record("MailchimpContracts3.Lists.InterestCategories.Interests.Delete.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.InterestCategories.Interests.Delete.route) }
            Self.record("MailchimpContracts3.Lists.InterestCategories.List.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.InterestCategories.List.route) }
            Self.record("MailchimpContracts3.Lists.InterestCategories.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.InterestCategories.Create.route) }
            Self.record("MailchimpContracts3.Lists.InterestCategories.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.InterestCategories.Get.route) }
            Self.record("MailchimpContracts3.Lists.InterestCategories.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.InterestCategories.Update.route) }
            Self.record("MailchimpContracts3.Lists.InterestCategories.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.InterestCategories.Delete.route) }
            Self.record("MailchimpContracts3.Lists.Locations.List.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Locations.List.route) }
            Self.record("MailchimpContracts3.Lists.Members.Actions.DeletePermanent.Create.route", expected: 5) {
                Benchmark.consume(MailchimpContracts3.Lists.Members.Actions.DeletePermanent.Create.route)
            }
            Self.record("MailchimpContracts3.Lists.Members.Activity.List.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Members.Activity.List.route) }
            Self.record("MailchimpContracts3.Lists.Members.ActivityFeed.List.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Members.ActivityFeed.List.route) }
            Self.record("MailchimpContracts3.Lists.Members.Events.List.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Members.Events.List.route) }
            Self.record("MailchimpContracts3.Lists.Members.Events.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Members.Events.Create.route) }
            Self.record("MailchimpContracts3.Lists.Members.Goals.List.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Members.Goals.List.route) }
            Self.record("MailchimpContracts3.Lists.Members.Notes.List.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Members.Notes.List.route) }
            Self.record("MailchimpContracts3.Lists.Members.Notes.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Members.Notes.Create.route) }
            Self.record("MailchimpContracts3.Lists.Members.Notes.Get.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Members.Notes.Get.route) }
            Self.record("MailchimpContracts3.Lists.Members.Notes.Update.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Members.Notes.Update.route) }
            Self.record("MailchimpContracts3.Lists.Members.Notes.Delete.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Members.Notes.Delete.route) }
            Self.record("MailchimpContracts3.Lists.Members.Tags.List.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Members.Tags.List.route) }
            Self.record("MailchimpContracts3.Lists.Members.Tags.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Members.Tags.Create.route) }
            Self.record("MailchimpContracts3.Lists.Members.List.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Members.List.route) }
            Self.record("MailchimpContracts3.Lists.Members.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Members.Create.route) }
            Self.record("MailchimpContracts3.Lists.Members.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Members.Get.route) }
            Self.record("MailchimpContracts3.Lists.Members.Upsert.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Members.Upsert.route) }
            Self.record("MailchimpContracts3.Lists.Members.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Members.Update.route) }
            Self.record("MailchimpContracts3.Lists.Members.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Members.Delete.route) }
            Self.record("MailchimpContracts3.Lists.MergeFields.List.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.MergeFields.List.route) }
            Self.record("MailchimpContracts3.Lists.MergeFields.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.MergeFields.Create.route) }
            Self.record("MailchimpContracts3.Lists.MergeFields.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.MergeFields.Get.route) }
            Self.record("MailchimpContracts3.Lists.MergeFields.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.MergeFields.Update.route) }
            Self.record("MailchimpContracts3.Lists.MergeFields.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.MergeFields.Delete.route) }
            Self.record("MailchimpContracts3.Lists.Segments.Members.List.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Segments.Members.List.route) }
            Self.record("MailchimpContracts3.Lists.Segments.Members.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Segments.Members.Create.route) }
            Self.record("MailchimpContracts3.Lists.Segments.Members.Delete.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Segments.Members.Delete.route) }
            Self.record("MailchimpContracts3.Lists.Segments.List.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Segments.List.route) }
            Self.record("MailchimpContracts3.Lists.Segments.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Segments.Create.route) }
            Self.record("MailchimpContracts3.Lists.Segments.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Segments.Get.route) }
            Self.record("MailchimpContracts3.Lists.Segments.BatchMembers.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Segments.BatchMembers.route) }
            Self.record("MailchimpContracts3.Lists.Segments.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Segments.Update.route) }
            Self.record("MailchimpContracts3.Lists.Segments.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Segments.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MailchimpContracts3.Lists.SignupForms.List.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.SignupForms.List.route) }
            Self.record("MailchimpContracts3.Lists.SignupForms.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.SignupForms.Create.route) }
            Self.record("MailchimpContracts3.Lists.Surveys.Actions.CreateEmail.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Surveys.Actions.CreateEmail.Create.route) }
            Self.record("MailchimpContracts3.Lists.Surveys.Actions.Publish.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Surveys.Actions.Publish.Create.route) }
            Self.record("MailchimpContracts3.Lists.Surveys.Actions.Unpublish.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Surveys.Actions.Unpublish.Create.route) }
            Self.record("MailchimpContracts3.Lists.Surveys.Actions.Replicate.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Lists.Surveys.Actions.Replicate.Create.route) }
            Self.record("MailchimpContracts3.Lists.Surveys.GetListId.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Surveys.GetListId.route) }
            Self.record("MailchimpContracts3.Lists.Surveys.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Surveys.Create.route) }
            Self.record("MailchimpContracts3.Lists.Surveys.GetListIdSurveyId.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Surveys.GetListIdSurveyId.route) }
            Self.record("MailchimpContracts3.Lists.Surveys.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Surveys.Update.route) }
            Self.record("MailchimpContracts3.Lists.Surveys.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Surveys.Delete.route) }
            Self.record("MailchimpContracts3.Lists.TagSearch.List.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.TagSearch.List.route) }
            Self.record("MailchimpContracts3.Lists.Webhooks.List.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Webhooks.List.route) }
            Self.record("MailchimpContracts3.Lists.Webhooks.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Webhooks.Create.route) }
            Self.record("MailchimpContracts3.Lists.Webhooks.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Webhooks.Get.route) }
            Self.record("MailchimpContracts3.Lists.Webhooks.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Webhooks.Update.route) }
            Self.record("MailchimpContracts3.Lists.Webhooks.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Lists.Webhooks.Delete.route) }
            Self.record("MailchimpContracts3.Lists.List.route", expected: 2) { Benchmark.consume(MailchimpContracts3.Lists.List.route) }
            Self.record("MailchimpContracts3.Lists.Create.route", expected: 2) { Benchmark.consume(MailchimpContracts3.Lists.Create.route) }
            Self.record("MailchimpContracts3.Lists.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts3.Lists.Get.route) }
            Self.record("MailchimpContracts3.Lists.BatchMembers.route", expected: 2) { Benchmark.consume(MailchimpContracts3.Lists.BatchMembers.route) }
            Self.record("MailchimpContracts3.Lists.Update.route", expected: 2) { Benchmark.consume(MailchimpContracts3.Lists.Update.route) }
            Self.record("MailchimpContracts3.Lists.Delete.route", expected: 2) { Benchmark.consume(MailchimpContracts3.Lists.Delete.route) }
            Self.record("MailchimpContracts3.Ping.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts3.Ping.Get.route) }
            Self.record("MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.List.route", expected: 3) {
                Benchmark.consume(MailchimpContracts3.Reporting.FacebookAds.EcommerceProductActivity.List.route)
            }
            Self.record("MailchimpContracts3.Reporting.FacebookAds.List.route", expected: 2) { Benchmark.consume(MailchimpContracts3.Reporting.FacebookAds.List.route) }
            Self.record("MailchimpContracts3.Reporting.FacebookAds.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts3.Reporting.FacebookAds.Get.route) }
            Self.record("MailchimpContracts3.Reporting.LandingPages.List.route", expected: 2) { Benchmark.consume(MailchimpContracts3.Reporting.LandingPages.List.route) }
            Self.record("MailchimpContracts3.Reporting.LandingPages.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts3.Reporting.LandingPages.Get.route) }
            Self.record("MailchimpContracts3.Reporting.Surveys.Questions.Answers.List.route", expected: 4) { Benchmark.consume(MailchimpContracts3.Reporting.Surveys.Questions.Answers.List.route) }
            Self.record("MailchimpContracts3.Reporting.Surveys.Questions.List.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Reporting.Surveys.Questions.List.route) }
            Self.record("MailchimpContracts3.Reporting.Surveys.Questions.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Reporting.Surveys.Questions.Get.route) }
            Self.record("MailchimpContracts3.Reporting.Surveys.Responses.List.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Reporting.Surveys.Responses.List.route) }
            Self.record("MailchimpContracts3.Reporting.Surveys.Responses.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts3.Reporting.Surveys.Responses.Get.route) }
            Self.record("MailchimpContracts3.Reporting.Surveys.List.route", expected: 2) { Benchmark.consume(MailchimpContracts3.Reporting.Surveys.List.route) }
            Self.record("MailchimpContracts3.Reporting.Surveys.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts3.Reporting.Surveys.Get.route) }
            Self.record("MailchimpContracts3.Reporting.List.route", expected: 2) { Benchmark.consume(MailchimpContracts3.Reporting.List.route) }
        }
    }
#endif
