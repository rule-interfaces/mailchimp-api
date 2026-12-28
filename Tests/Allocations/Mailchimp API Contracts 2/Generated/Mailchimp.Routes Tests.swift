#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Mailchimp_API_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("MailchimpContracts2.Ecommerce.Orders.List.route", expected: 2) { Benchmark.consume(MailchimpContracts2.Ecommerce.Orders.List.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Carts.Lines.List.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Carts.Lines.List.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Create.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Get.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Get.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Update.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Update.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Delete.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Carts.Lines.Delete.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Carts.List.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Carts.List.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Carts.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Carts.Create.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Carts.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Carts.Get.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Carts.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Carts.Update.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Carts.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Carts.Delete.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Customers.List.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Customers.List.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Customers.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Customers.Create.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Customers.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Customers.Get.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Customers.Upsert.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Customers.Upsert.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Customers.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Customers.Update.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Customers.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Customers.Delete.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Orders.Lines.List.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Orders.Lines.List.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Create.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Get.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Get.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Update.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Update.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Delete.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Orders.Lines.Delete.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Orders.List.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Orders.List.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Orders.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Orders.Create.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Orders.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Orders.Get.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Orders.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Orders.Update.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Orders.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Orders.Delete.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Images.List.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Images.List.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Images.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Images.Create.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Images.Get.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Images.Get.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Images.Update.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Images.Update.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Images.Delete.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Images.Delete.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Variants.List.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Variants.List.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Variants.Create.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Variants.Create.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Variants.Get.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Variants.Get.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Variants.Upsert.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Variants.Upsert.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Variants.Update.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Variants.Update.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Variants.Delete.route", expected: 4) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Variants.Delete.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.List.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.List.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Create.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Get.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Upsert.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Upsert.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Update.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Products.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Products.Delete.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.List.route", expected: 4) {
                Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.List.route)
            }
            Self.record("MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Create.route", expected: 4) {
                Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Create.route)
            }
            Self.record("MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Get.route", expected: 4) {
                Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Get.route)
            }
            Self.record("MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Update.route", expected: 4) {
                Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Update.route)
            }
            Self.record("MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Delete.route", expected: 4) {
                Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.PromoRules.PromoCodes.Delete.route)
            }
            Self.record("MailchimpContracts2.Ecommerce.Stores.PromoRules.List.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.PromoRules.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("MailchimpContracts2.Ecommerce.Stores.PromoRules.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.PromoRules.Create.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.PromoRules.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.PromoRules.Get.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.PromoRules.Update.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.PromoRules.Update.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.PromoRules.Delete.route", expected: 3) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.PromoRules.Delete.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.List.route", expected: 2) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.List.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Create.route", expected: 2) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Create.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Get.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Update.route", expected: 2) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Update.route) }
            Self.record("MailchimpContracts2.Ecommerce.Stores.Delete.route", expected: 2) { Benchmark.consume(MailchimpContracts2.Ecommerce.Stores.Delete.route) }
            Self.record("MailchimpContracts2.Ecommerce.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts2.Ecommerce.Get.route) }
            Self.record("MailchimpContracts2.FacebookAds.List.route", expected: 2) { Benchmark.consume(MailchimpContracts2.FacebookAds.List.route) }
            Self.record("MailchimpContracts2.FacebookAds.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts2.FacebookAds.Get.route) }
            Self.record("MailchimpContracts2.FileManager.Files.List.route", expected: 2) { Benchmark.consume(MailchimpContracts2.FileManager.Files.List.route) }
            Self.record("MailchimpContracts2.FileManager.Files.Create.route", expected: 2) { Benchmark.consume(MailchimpContracts2.FileManager.Files.Create.route) }
            Self.record("MailchimpContracts2.FileManager.Files.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts2.FileManager.Files.Get.route) }
            Self.record("MailchimpContracts2.FileManager.Files.Update.route", expected: 2) { Benchmark.consume(MailchimpContracts2.FileManager.Files.Update.route) }
            Self.record("MailchimpContracts2.FileManager.Files.Delete.route", expected: 2) { Benchmark.consume(MailchimpContracts2.FileManager.Files.Delete.route) }
            Self.record("MailchimpContracts2.FileManager.Folders.Files.List.route", expected: 3) { Benchmark.consume(MailchimpContracts2.FileManager.Folders.Files.List.route) }
            Self.record("MailchimpContracts2.FileManager.Folders.List.route", expected: 2) { Benchmark.consume(MailchimpContracts2.FileManager.Folders.List.route) }
            Self.record("MailchimpContracts2.FileManager.Folders.Create.route", expected: 2) { Benchmark.consume(MailchimpContracts2.FileManager.Folders.Create.route) }
            Self.record("MailchimpContracts2.FileManager.Folders.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts2.FileManager.Folders.Get.route) }
            Self.record("MailchimpContracts2.FileManager.Folders.Update.route", expected: 2) { Benchmark.consume(MailchimpContracts2.FileManager.Folders.Update.route) }
            Self.record("MailchimpContracts2.FileManager.Folders.Delete.route", expected: 2) { Benchmark.consume(MailchimpContracts2.FileManager.Folders.Delete.route) }
            Self.record("MailchimpContracts2.FileManager.List.route", expected: 2) { Benchmark.consume(MailchimpContracts2.FileManager.List.route) }
            Self.record("MailchimpContracts2.LandingPages.Actions.Publish.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts2.LandingPages.Actions.Publish.Create.route) }
            Self.record("MailchimpContracts2.LandingPages.Actions.Unpublish.Create.route", expected: 3) { Benchmark.consume(MailchimpContracts2.LandingPages.Actions.Unpublish.Create.route) }
            Self.record("MailchimpContracts2.LandingPages.Content.Get.route", expected: 3) { Benchmark.consume(MailchimpContracts2.LandingPages.Content.Get.route) }
            Self.record("MailchimpContracts2.LandingPages.List.route", expected: 2) { Benchmark.consume(MailchimpContracts2.LandingPages.List.route) }
            Self.record("MailchimpContracts2.LandingPages.Create.route", expected: 2) { Benchmark.consume(MailchimpContracts2.LandingPages.Create.route) }
            Self.record("MailchimpContracts2.LandingPages.Get.route", expected: 2) { Benchmark.consume(MailchimpContracts2.LandingPages.Get.route) }
            Self.record("MailchimpContracts2.LandingPages.Update.route", expected: 2) { Benchmark.consume(MailchimpContracts2.LandingPages.Update.route) }
            Self.record("MailchimpContracts2.LandingPages.Delete.route", expected: 2) { Benchmark.consume(MailchimpContracts2.LandingPages.Delete.route) }
        }
    }
#endif
